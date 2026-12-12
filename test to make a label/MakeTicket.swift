//
//  MakeTicket.swift
//  test to make a label
//
//  Created by Adon Omeri on 21/11/2023.
//

import SwiftUI

struct MakeTicket: View {
	@State var symbol: String = ""
	@State var jobToDo: String = ""
	@State var date: String = ""
	@State var location: String = ""

	@State var bgColour = Color(.blue)

	@State var titleTextColour = Color(.black)
	@State var bodyTextColour = Color(.black)
	@State var symbolTextColour = Color(.black)

	@State var titleSize: Float = 30
	@State var bodySize: Float = 20

	@State var symbolIsEnabled: Bool = true
	@State var cornerRadius: Float = 25

	@State var titleOfTicket: String = ""

	@State var blur: Int = 0

	var body: some View {
		VStack {
			Text("Ticket Creator")
				.font(.system(.largeTitle, design: .rounded))
				.fontWeight(.black)
				.foregroundColor(Color.blue)
				.padding(.leading)
				.padding(.trailing)

			Text("By Adon")
				.padding(.bottom)
				.font(.system(.callout, design: .rounded))
		}

		List {
			DisclosureGroup("Content") {
				DisclosureGroup("Symbol") {
					Toggle(isOn: $symbolIsEnabled) {
						Label("Include Symbol", systemImage: "square")
					}

					if symbolIsEnabled {
						Label("Insert the symbol to use or leave empty to have no symbol", systemImage: "square.dashed")
							.font(.caption)

						TextField(
							"Symbol to use",
							text: $symbol
						)
						.padding()
						.background(RoundedRectangle(cornerRadius: 25))
						.foregroundStyle(.placeholder)
						.padding(.trailing)
						.padding(.leading)
						.textInputAutocapitalization(.never)
						.autocorrectionDisabled()
					}
					if symbolIsEnabled == false {
						@State var symbol = "srgvrtg"
					}
				}

				DisclosureGroup("Text") {
					Label("Your task you need to do or your title",
					      systemImage: "checklist")
						.font(.caption)

					TextField(
						"Job to do",
						text: $jobToDo
					)
					.padding()
					.background(RoundedRectangle(cornerRadius: 25))
					.foregroundStyle(.placeholder)
					.padding(.trailing)
					.padding(.leading)
					.textInputAutocapitalization(.words)

					Label("The date of the event or your subheading",
					      systemImage: "calendar")
						.font(.caption)

					TextField(
						"Date to have",
						text: $date
					)
					.padding()
					.background(RoundedRectangle(cornerRadius: 25))
					.foregroundStyle(.placeholder)
					.padding(.trailing)
					.padding(.leading)
					.textInputAutocapitalization(.words)

					Label("The location of the event or your details",
					      systemImage: "location")
						.font(.caption)

					TextField(
						"Location to be",
						text: $location
					)
					.padding()
					.background(RoundedRectangle(cornerRadius: 25))
					.foregroundStyle(.placeholder)
					.padding(.trailing)
					.padding(.leading)
					.textInputAutocapitalization(.words)
				}
			}

			DisclosureGroup("Formatting") {
				ColorPicker("Background colour", selection: $bgColour)

				ColorPicker("Title Text colour", selection: $titleTextColour)
				ColorPicker("Body Text colour", selection: $bodyTextColour)
				ColorPicker("Symbol Text colour", selection: $symbolTextColour)

				Stepper(value: $cornerRadius, in: 1 ... 100) {
					Text("Corner Radius: \(round(cornerRadius), specifier: "%.0f")")
				}

				Slider(value: $cornerRadius, in: 0 ... 100) {
					Text("Corner Radius Size")
				}

				Stepper(value: $titleSize, in: 1 ... 300) {
					Text("Title Text: \(round(titleSize), specifier: "%.0f")")
				}

				Slider(value: $titleSize, in: 0 ... 300) {
					Text("Title Text Size")
				}

				Stepper(value: $bodySize, in: 1 ... 300) {
					Text("Body Text: \(round(bodySize), specifier: "%.0f")")
				}

				Slider(value: $bodySize, in: 0 ... 300) {
					Text("Body Text Size")
				}
			}
		}

		Spacer()
		Spacer()

		Text("Unfortunately you will have to screenshot the ticket below while the developer adds better code")
			.font(.caption)
			.padding(.trailing)
			.padding(.leading)
			.padding(.bottom)
			.padding(.bottom)
			.padding(.bottom)

		HStack {
			ZStack {
				RoundedRectangle(cornerRadius: CGFloat(cornerRadius))
					.foregroundStyle(bgColour)
					.frame(width: 300, height: 200)
					.blur(radius: CGFloat(blur))

				HStack {
					Image(systemName: symbol)
						.font(.largeTitle)
						.foregroundStyle(symbolTextColour)

					VStack {
						Text(jobToDo)
							.foregroundStyle(titleTextColour)
							.font(.system(size: CGFloat(titleSize), weight: .light, design: .rounded))
							.frame(maxWidth: .infinity, alignment: .bottomLeading)

						Text(date)
							.foregroundStyle(bodyTextColour)
							.font(.system(size: CGFloat(bodySize), weight: .regular, design: .rounded))
							.frame(maxWidth: .infinity, alignment: .bottomLeading)

						Text(location)
							.foregroundStyle(bodyTextColour)
							.font(.system(size: CGFloat(bodySize), weight: .regular, design: .rounded))
							.frame(maxWidth: .infinity, alignment: .bottomLeading)
					}
				}

				.padding()
			}
		}
		.frame(maxWidth: 200, alignment: .center)
		.padding()
		.padding(.trailing)
		.padding(.leading)
	}
}
