import 'package:flutter/material.dart';

class VisionTab extends StatelessWidget {
  const VisionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Vision & Purpose'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'The Sole Purpose and Vision Behind TrasH_UENR_GRP9',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Text(
              'In an era where environmental sustainability has become the cornerstone of global progress, TrasH_UENR_GRP9 emerges as a beacon of innovation and responsibility. Our project is not merely an application; it is a comprehensive ecosystem designed to revolutionize waste management practices, foster community engagement, and pave the way for a cleaner, greener future. At its core, TrasH_UENR_GRP9 is driven by an unwavering commitment to addressing one of humanity\'s most pressing challenges: the efficient and sustainable management of waste.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'The primary purpose of TrasH_UENR_GRP9 is to bridge the gap between individuals, communities, and effective waste disposal services. In many urban and rural areas, particularly in developing regions like Ghana, waste management infrastructure often falls short of the growing demands. Improper disposal leads to environmental pollution, health hazards, and economic losses. Our app serves as a digital bridge, connecting users with reliable waste pickup services, ensuring that waste is collected, sorted, and processed in an environmentally friendly manner.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Beyond mere collection, TrasH_UENR_GRP9 is dedicated to promoting recycling and resource recovery. We recognize that waste is not just refuse but a potential resource. Through our platform, users can learn about recycling processes, identify recyclable materials, and contribute to a circular economy. The app features an interactive recycling guide that educates users on the importance of sorting waste at the source, reducing contamination, and maximizing the value extracted from discarded materials. By empowering users with knowledge, we aim to transform passive consumers into active participants in environmental stewardship.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Our vision extends far beyond the confines of a single application. We envision a world where waste management is seamless, intelligent, and integrated into daily life. Imagine a future where smart sensors in bins communicate with our app to optimize collection routes, reducing fuel consumption and carbon emissions. Picture communities where recycling rates soar due to gamified incentives and social recognition. Envision a global network of environmentally conscious citizens, united by a common goal of preserving our planet for future generations.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'TrasH_UENR_GRP9 is built on the foundation of innovation and technology. We leverage cutting-edge mobile technologies, including Flutter for cross-platform development, Firebase for robust backend services, and Hive for efficient local data storage. Our commitment to using open-source technologies ensures accessibility and scalability. Moreover, we prioritize user experience, designing an intuitive interface that caters to users of all ages and technical backgrounds.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Education and awareness are central to our mission. The app includes comprehensive resources on environmental issues, waste reduction strategies, and sustainable living practices. We believe that informed citizens are empowered citizens. By providing accurate, engaging content, we aim to inspire behavioral changes that have lasting impacts on the environment.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Community engagement is another cornerstone of our vision. TrasH_UENR_GRP9 fosters a sense of collective responsibility through features like community challenges, leaderboards, and collaborative initiatives. Users can join local clean-up drives, share success stories, and motivate others to participate. This social aspect transforms waste management from a solitary chore into a shared adventure, building stronger, more connected communities.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Sustainability is not just an objective; it is our guiding principle. Every aspect of TrasH_UENR_GRP9 is designed with long-term environmental impact in mind. From energy-efficient app performance to partnerships with eco-friendly service providers, we strive to minimize our carbon footprint. Our vision includes expanding to other regions, adapting to local needs, and continuously evolving based on user feedback and technological advancements.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'The economic implications of effective waste management cannot be overlooked. TrasH_UENR_GRP9 aims to create job opportunities in the waste sector, from collection and sorting to recycling and upcycling. By formalizing and professionalizing waste services, we contribute to economic development while improving environmental outcomes. Our platform also explores innovative financing models, including partnerships with NGOs, government agencies, and private sector entities.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Data-driven decision making is integral to our approach. The app collects anonymized usage data to identify trends, optimize services, and measure impact. This information helps us refine our strategies, allocate resources effectively, and demonstrate the tangible benefits of our initiatives. Transparency in data usage builds trust and accountability.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Looking ahead, TrasH_UENR_GRP9 aspires to be a catalyst for global change. We envision a future where our model inspires similar initiatives worldwide, creating a network of interconnected waste management ecosystems. Through international collaborations, knowledge sharing, and technology transfer, we aim to amplify our impact on a global scale.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'In conclusion, TrasH_UENR_GRP9 is more than an app; it is a movement. Our sole purpose is to make waste management accessible, efficient, and sustainable. Our vision is a world where every individual, community, and nation embraces responsible waste practices, leading to cleaner environments, healthier populations, and a more prosperous future. By choosing TrasH_UENR_GRP9, users are not just adopting a tool; they are joining a revolution for a better planet.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Join us in this transformative journey. Together, we can turn the tide on waste and build a sustainable legacy for generations to come.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}