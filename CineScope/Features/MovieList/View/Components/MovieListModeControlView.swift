//
//  MovieListModeControlView.swift
//  CineScope
//
//  Created by Agah Ozdemir on 6.08.2025.
//

import UIKit

protocol MovieListModeControlViewDelegate: AnyObject {
    func didChangeMode(to pagingMode: Bool)
}

final class MovieListModeControlView: UIView {

    // MARK: - UI

    private lazy var pageButton: UIButton = {
        let button = makeModeButton(
            title: L.MovieList.flow,
            systemImageName: "rectangle.portrait.on.rectangle.portrait"
        )
        button.addTarget(self, action: #selector(didTapPageMode), for: .touchUpInside)
        return button
    }()

    private lazy var flowButton: UIButton = {
        let button = makeModeButton(
            title: L.MovieList.focused,
            systemImageName: "rectangle.stack"
        )
        button.addTarget(self, action: #selector(didTapFlowMode), for: .touchUpInside)
        return button
    }()

    private lazy var stackView: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [pageButton, flowButton])
        stack.axis = .horizontal
        stack.spacing = 8
        stack.distribution = .fillEqually
        return stack
    }()

    // MARK: - Properties

    weak var delegate: MovieListModeControlViewDelegate?

    private var isPagingMode: Bool = true {
        didSet {
            updateButtonStates()
            delegate?.didChangeMode(to: isPagingMode)
        }
    }

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
        updateButtonStates()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupView() {
        // Blur efektli arka plan (iOS 13+)
        let blur = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))
        blur.layer.cornerRadius = 16
        blur.clipsToBounds = true
        blur.translatesAutoresizingMaskIntoConstraints = false

        addSubview(blur)
        addSubview(stackView)

        stackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            blur.topAnchor.constraint(equalTo: topAnchor),
            blur.bottomAnchor.constraint(equalTo: bottomAnchor),
            blur.leadingAnchor.constraint(equalTo: leadingAnchor),
            blur.trailingAnchor.constraint(equalTo: trailingAnchor),

            stackView.topAnchor.constraint(equalTo: topAnchor, constant: 4),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -4),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 4),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -4),
        ])

        layer.cornerRadius = 16
        layer.masksToBounds = true
    }

    private func makeModeButton(title: String, systemImageName: String) -> UIButton {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 15, weight: .medium)
        let image = UIImage(systemName: systemImageName, withConfiguration: config)

        button.setImage(image, for: .normal)
        button.setTitle(" \(title)", for: .normal)

        button.tintColor = .label
        button.setTitleColor(.label, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 15, weight: .medium)

        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
        button.layer.cornerRadius = 12
        button.layer.masksToBounds = true
        button.semanticContentAttribute = .forceLeftToRight

        return button
    }

    private func updateButtonStates() {
        let selectedColor = MovieListPalette.modeSelectedBackground
        let normalColor = MovieListPalette.modeNormalBackground

        let selectedTextColor: UIColor = MovieListPalette.modeSelectedText
        let normalTextColor: UIColor = MovieListPalette.modeNormalText

        func animate(_ button: UIButton, isSelected: Bool) {
            UIView.transition(with: button, duration: 0.25, options: [.transitionCrossDissolve], animations: {
                button.backgroundColor = isSelected ? selectedColor : normalColor
                button.setTitleColor(isSelected ? selectedTextColor : normalTextColor, for: .normal)
                button.tintColor = isSelected ? selectedTextColor : normalTextColor
                button.layer.shadowColor = isSelected ? UIColor.systemBlue.cgColor : UIColor.clear.cgColor
                button.layer.shadowRadius = isSelected ? 6 : 0
                button.layer.shadowOpacity = isSelected ? 0.3 : 0
                button.layer.shadowOffset = CGSize(width: 0, height: 2)
            })
        }

        animate(pageButton, isSelected: isPagingMode)
        animate(flowButton, isSelected: !isPagingMode)
    }

    // MARK: - Actions

    @objc private func didTapPageMode() {
        isPagingMode = true
    }

    @objc private func didTapFlowMode() {
        isPagingMode = false
    }
}
