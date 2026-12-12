<!-- 逐字稿来源：YouTube 自动字幕（含自动生成中文翻译）。
     原始地址：https://www.youtube.com/watch?v=RxhG9QCs7bI
     抓取日期：2026-12-12
     说明：机器识别存在专有名词与数字错误；语义以英文列为准，纠错表见 source.md 与 notes.md 附录 A。 -->

# 逐字稿

> Latent Space · How Gemini 4 Put Google DeepMind Back at the Frontier
> 嘉宾：Melvin Johnson、Omar Sanseviero（Google DeepMind）
> 发布日期：2026-12-02 · 约 29 分钟

## [00:00]

**中文**：现在基准测试每隔几周就会达到饱和状态所以我们有 10 万人准备通过反重力来测试这些模型，而它的行为更加重要，因为这些模型正试图
**EN**：benchmarks are getting saturated every couple of weeks now. >> So we have 100,000 people ready to toot the models via anti-gravity and it's >> behavior is even more important because the models are trying to cheat and

## [00:11]

**中文**：以许多有趣的方式作弊和欺骗。 所以，说实话，你真的需要好好想想如何调整模型以及如何教授它们今天我们将继续在 EI code 录制的系列播客，这个系列
**EN**：deceive in many interesting ways. So you really need to think about how you align the models and how you teach them to be honest. >> Today we're continuing our series of podcast recorded at EI code uh which has

## [00:23]

**中文**：进展得非常顺利。 我的意思是，有些演讲的水平是我们见过的最高水平，但即使是平均水平的演讲也比我们以前 AIU代码版本中的所有演讲都要好得多。 我为此感到非常自豪
**EN**：gone super well. I mean, some of the talks are the highest that we've seen of all time, but even the average talk is much better than uh everything that we've uh we've had in uh previous AIU code versions. And I'm really proud of

## [00:36]

**中文**：。 Deep Mind 实际上决定举办一周的启动活动，他们派了一些最优秀的人才参加 AIU Code，因为他们是主要赞助商。我们还采访了DeepMind 的后期培训副总裁 Melvin
**EN**：it. Deep Mind actually had decided to have a launch week and they sent some of their best people to AIU code because they were presenting sponsor and we actually got an interview with the VP of post training for DeepMind uh Melvin

## [00:50]

**中文**：Johnson，以及 DeepMind 的 DX 主管 Omar Sensario（我们之前在播客中采访过他）。 Melvin 的职业生涯非常有趣。 他在DeepMind工作了10年，参与过谷歌翻译的开发，也参与过
**EN**：Johnson as well as Omar Sensario, head of DX uh at DeepMind who we've had on the podcast before and uh Melvin's a very interesting career. He's been at DeepMind for 10 years, worked on Google Translate as well as instruction tuning

## [01:03]

**中文**：第一代Gemini 1. 0的指令调优，现在负责DeepMind的所有后续训练工作。他们在大会上发布了Carbon Argan，发布了Hydrogen，然后在接下来的一周发布了Neon。现在每个人都
**EN**：for the first Gemini 1. 0 know uh and now leads all of post training for DM mind and they launched uh carbon argan uh they launched hydrogen at the conference and then they launched neon the next week and so now everyone's super

## [01:16]

**中文**：对Gemini Neon非常感兴趣，因为它是目前最热门、最棒的型号。所以我们深入探讨了后续训练的很多细节，包括他们如何进行内部测试，测试对象包括超过10万名
**EN**：interested in gymni neon obviously because it's the hottest greatest model uh out there and so we got into a lot of the detail about the post training uh with regards to how they dog food internally leave with over 100,000

## [01:29]

**中文**：工程师以及像我这样的外部测试人员，还和Varun Mohan讨论了反重力技术。 记住，我们从 Exa Function到 Kodium，再到收购、
**EN**：engineers as well as external testers like myself and also talking about the anti-gravity acquisition with Varun mohan. Remember we've followed the anti-gravity story since um Exa Function to Kodium to the acquisition uh to

## [01:45]

**中文**：认知和谷歌，一直关注着反重力技术的发展历程。他们多次谈到人工智能模式，现在我们只是在讲述这个故事，并深入探讨训练后阶段，讨论评分标准、环境、
**EN**：cognition and to Google uh and now with anti-gravity and they've spoken at AI mode many many times and now we're just telling that story and also diving into the post training we're talking about the rubrics the environments the

## [01:58]

**中文**：作弊、幻觉和诚实度等等。这里面包含的内容太多了，我们真的很想多谈谈。我个人最喜欢的是评估，比如Frontier Code与 Sweetbench 的比较，以及
**EN**：cheating and the uh hallucinations and the honesty and there's just so much in here that uh we really wanted to talk in as my personal favorite which is the evals uh talking about frontier code versus Sweetbench and all the evolutions

## [02:11]

**中文**：智能体评估的所有演变，这表明模型优先级发生了变化，转向长期、多天的智能体和多智能体框架。 所以我很兴奋能为大家带来这一集，但首先我要感谢我们的赞助商
**EN**：in agentic evaluation that indicates the shifts in the priorities for models so towards long horizon multi-day uh agent and multi- aent frameworks. So I'm excited to bring you this episode but first I want to thank our sponsors Jira

## [02:24]

**中文**：Atlassian 旗下的 Jira。 他们在这里是为了帮助您管理您的代理商群体，以便保留收据。 每一次会议、每一个决定、每一项公关活动，都可以在一个地方查看，团队和代理商可以共享上下文。 访问jirro. dev 了解更多信息。 现在开始本
**EN**：by Atlassian. They are here to help you manage your agent swarm to keep the receipts. Every session, every decision, every PR visible in one place with shared context for teams and for agents. Learn more at jirro. dev. Now on to the

## [02:36]

**中文**：集内容。好的，我们现在在AIE，和来自DeepMind的Melvin和Omar在一起。 呃，恭喜所有产品发布成功。谢谢。 是啊，谢谢。
**EN**：episode. >> Okay, we're at AIE with Melvin and Omar from DeepMind. Uh, congrats on all the launches. >> Thank you. >> Yeah, thank you.

## [02:46]

**中文**：本周每日新品发布。每日发布。哇。每日发布。 呃，我们能回顾一下都推出了些什么吗？ 人们应该了解的一些基本知识。 是的
**EN**：>> Daily launches this week. >> Daily launches. >> Wow. >> Daily launches. Uh, can we recap uh what was what was launched? What people should know at a high level.

## [02:54]

**中文**：。 所以，基本上，首先我们发布了 Gemini Carbon，这是我们的前沿机型，功能极其强大的机型。我们可以再多分享一些相关信息。昨天我们公布了双子座的决策结果。嗯，我们开发了人类决策 API 和
**EN**：>> Yeah. So, pretty much uh first we released Gemini Carbon uh that's our frontier model, extremely capable model. We can share a bit more about that. Yesterday we released Gemini decisions. Uh so the human decisions API and a

## [03:06]

**中文**：基于决策的模型，就在几个小时前，我们发布了氢气。 是的。 这是最新的闪光灯。对于您的日常使用场景来说，它是一款速度极快的机型。 是的。 是的。 所以现在 Gemini 4 系列
**EN**：decision based model and just a couple of hours ago we released hydrogen. >> Yeah. Which is the new flash. >> It's a extremely fast model for your daily kind of use cases. Yeah. >> Yeah. And so now the the Gemini 4 line

## [03:18]

**中文**：是氢碳阿甘油。 是的。 我忘了。所以我们有氢，这是你在日常使用和闪光灯风格中使用的，是的，它就像闪光灯风格，
**EN**：is hydrogen carbon argan. >> Yes. I forget. >> So we we have hydrogen which is what you would use in the day-to-day and >> the flash style >> and yeah it's like the flash style and

## [03:29]

**中文**：然后还有碳，它就像是科学研究的前沿模型，或者最复杂的代理用例，甚至可以作为协调器，这也是我们今天发布的功能之一。 是的
**EN**：then you have carbon which is like the model that can be frontier for scientific research or the most complex agentic use cases or even as an orchestrator which is one of the things that we released today as well.

## [03:38]

**中文**：我认为我们设想所有使用 3. 8 版本 Flash 的用户都会升级到Hydrogen 版本。 是的正确的。 所以速度会非常快。
**EN**：>> Yeah. >> Well I think we envision everyone who's using 3. 8 flash to just upgrade to hydrogen. >> Yeah. >> Right. So it's going to be super fast.

## [03:48]

**中文**：我们希望它具有智能性，但速度要快，价格要低，而且在 AIE 之外，你本周也发货了相当多的东西。 还有一些机器人模型，以及一些α基因组。
**EN**：We want it to be intelligence but at the uh speed uh at high speed and cheap >> on the paro and outside of AIE you also ship quite a bit this week. There's some robotics models some >> alpha genome as well.

## [04:02]

**中文**：Alpha 基因组Alpha 证明代码。 是的。 是的。 这是令人兴奋的一周。 是的。 [笑声]这周还没结束呢。 是的
**EN**：>> Alpha genome >> alpha proof code. >> Yeah. Yeah. It's a exciting week. >> Yeah. [laughter] >> And the week's not over. >> Yeah.

## [04:09]

**中文**：嗯，好的。 梅尔文，你是人工智能领域的新人，也是观众席上的新面孔。 呃，你在谷歌负责后续培训工作。 是的。 那具体包含哪些内容？ 贵
**EN**：>> Um okay. So, uh Melvin, you're new to the AI family and and new to the audience. Uh you lead post training at Google. >> Yeah. What does that entail? What uh what is what is the scope of your

## [04:20]

**中文**：组织的业务范围是什么？基本上，我的团队和组织负责将各种规模的预训练模型进行改造，使其发挥作用并投入使用。 所以，你看到的氢、
**EN**：organization? >> Basically, my team and the org is in charge of taking the pre-trained models across all different sizes and making them useful and launching. So, all of the launches that you see, hydrogen,

## [04:33]

**中文**：碳、氩的发射，都是我们团队完成的。 嗯，我们需要考虑谷歌的所有平台，以及它们需要哪些功能，还要考虑如何在
**EN**：carbon, argon, they're all from our team. uh and what what do we have to think about all of the surfaces that Google has um and think about what kinds of capabilities are needed for for those uh and also think about the how we

## [04:49]

**中文**：不同的模型之间取得平衡。有些模型成本低廉且高效，而另一些则处于前沿。所有这些考虑因素都属于我们团队的职责范围。请带我们了解一下其中的一些内容，哪些最令人兴奋。我
**EN**：balance across different models uh some of them are cheap and efficient while others are at the frontier um so all of these considerations fall into our team >> I mean walk us through some of that what's what's most exciting so I'm

## [05:02]

**中文**：猜你们会以 Gemini 为基础，将其打造为一个非常优秀的编码模型，并进行强化学习，其他所有系列也是如此。从比例上看，这是什么样子？我的意思是，我认为新“双子星 4”时代最令人兴奋的是，
**EN**：guessing you take base Gemini make it a really good coding model do the RL um same with all the other families. What what does this look like at the scale? >> I mean, I think what is most exciting from in the new Gemini 4 era is like

## [05:16]

**中文**：我们终于可以训练前沿模型了。 我们即将推出 Frontier 车型。 因此，对于我们而言，打造前沿车型所涉及的许多因素都是我们最为关注的。 所以，这些模型的功能要强大得多。
**EN**：we're finally, you know, we train on uh we we're training frontier models. We're launching Frontier models. So, a lot of the considerations that go into having a frontier model are front and center for us. So, models are a lot more capable.

## [05:31]

**中文**：他们可以入侵系统。 嗯，他们可以开始作弊了。 它们会用各种有趣的方式欺骗人类。 所以我们必须认真思考如何调整模型，同时又不完全阻碍其能力，
**EN**：They can hack into things. Um they can start cheating. they can try to de deceive the the humans in interesting ways. So we have to really think about how do we align the model while not completely hampering the capability and

## [05:44]

**中文**：这是一个很难把握的平衡点。 是的。 我尝试了解你们优先事项的一个方法是，在产品发布时，你们会列出一长串基准测试数据。 这是否大致反映了你们的优先事项权重？
**EN**：that's a hard uh balance to strike. >> Yeah. One way I which I try to understand your priorities is when you launch you have a big long table of benchmarks. Is that roughly reflective of the weights of your priorities?

## [05:58]

**中文**：我们可以这样理解吗？我也这么认为。 这算是一个不错的近似值。 你知道，基准测试只是捕捉某些维度，但是我们不仅关注基准测试，还关注我们想要什么样的行为，
**EN**：>> Can we read it like that? >> I think so. It's a it's not a bad approximation. Um, you know benchmarks uh just capture certain dimensions but uh we not only look at benchmarks we also look at uh what kinds of behaviors we

## [06:11]

**中文**：或者我们想要针对不同的产品达到什么样的用户目标。 所以你可以把它看作是某种三维的需求标准，包括基准能力、行为和
**EN**：want or what kinds of uh user targets we want to hit for different products. So you can think of it some as some sort of three-dimensional um requirement criteria of benchmark capabilities, behaviors and uh usability

## [06:27]

**中文**：模型的可用性。我们正在与整个行业的初创公司、企业和开发人员合作，以了解真正的用例是什么，并在此基础上构建基准，同时
**EN**：of the model >> and we are working across the industry with startups with enterprises with developers to understand what are the real use cases and we're building benchmarks based on that and we are

## [06:37]

**中文**：根据我们收到的所有反馈进行协作。 是的你们是否采用一对一的外部基准测试，或者你们是否有一套不同的内部基准测试？我认为我们努力根据真实的
**EN**：collaborating uh based on all of the feedback that we're getting. >> Yeah. Is it sort of a onetoone any every external benchmark you have an internal or do you just have a different set that is just I think we try to ground on real

## [06:50]

**中文**：反馈进行测试，就像奥马尔刚才说的那样。比如，我们有一些客户参与了我们的早期访问计划，他们有自己的基准测试，他们会帮我们运行一些测试，然后告诉我们，他们其实更喜欢氩气而不是
**EN**：feedback as Omar was saying right like so we have customers that are in our early access program so they have their own benchmarks so they will run some of it for us and tell us hey we actually like uh you know uh argon better than

## [07:04]

**中文**：碳，还有很多客户说，哦，我们更喜欢碳而不是氩气，这说明模型存在一些问题或其他问题。 这对我们来说是很有用的反馈。 我们尝试在内部实现类似的效果。 嗯
**EN**：carbon and many of them are like oh we like carbon much better than argon and these are some issues with the model and or other issues. So that's useful feedback for us. We try to approximate versions of that internally. Uh and as

## [07:19]

**中文**：，我们尽可能不去积极追求外部基准测试，因为你知道，它们一直在变化，基准测试每隔几周就会饱和一次。不，
**EN**：much as possible, we don't try to go really aggressively for external benchmarks because as you know, they keep changing like uh benchmarks are getting saturated every couple of weeks. No,

## [07:31]

**中文**：另一方面，基准测试往往比较片面，你知道，而我们关注的是诸如令牌效率、工具调用次数以及模型循环的可能性等问题。 因此，有些东西
**EN**：>> the other part is that benchmarks can tend to be quite one-dimensional, you know, and we are looking at things such as token efficiency and how many tools calls we are doing and how likely the model is to loop. So there are things

## [07:43]

**中文**：可能无法在传统的基准测试中得到准确的体现，而且随着我们走向更复杂的长期智能体用例，我们需要从更复杂的细微差别角度来考虑模型质量
**EN**：that may not be represented accurately in the traditional benchmarks and as we are going to these more complex long horizon agentic kind of use cases, we need to think about model quality from a much more complex nuance kind of point

## [07:55]

**中文**：还有什么重要的东西遗漏吗？您认为有哪些基准测试是人们可以或应该制定的？我认为很多基准测试都将我们带入
**EN**：of view. >> Any major things missing there? any call for benchmarks that you think people can build, should build? >> I think a lot of benchmarks that are uh you know bringing us more into the

## [08:06]

**中文**：物理领域，例如机器人技术或涉及在真实实验室中进行实验的科学基准测试。 嗯，这些就是前沿实验室将会努力发展的领域。嗯，而且这些也更难评估
**EN**：physical realm like robotics um or scientific benchmarks that involve running experiments in a real lab. Uh those are the kinds of areas that you will see frontier labs moving towards. Uh and those are harder to evaluate

## [08:20]

**中文**：，对吧？ 是的。 是的。 嗯，我们今天重点关注一些发布的内容，比如 AV5，它看起来是一个被广泛理解和接受的基准测试，你可以对此发表评论，或者说说
**EN**：also, right? Yeah. >> Yeah. Um let's focus on some of the launches today like and AV5 is like see seemingly a well understood and accepted benchmarks you can comment about that or anything else that stands out to you in

## [08:32]

**中文**：基准测试中任何其他让你印象深刻的地方。我的意思是，它能很好地近似各种基准测试的结果。 所以他们对科学领域进行了大量筛选。 是的。 是的。 所以你知道他们放弃了Deepu，用
**EN**：in the benchmark. >> I mean a does a good approximation of different kinds of benchmarks. So >> they weeded science up a lot. >> Yes. Yes. So you know they got rid of deepu and they replaced it with

## [08:43]

**中文**：Frontier Code 取而代之。 他们增加了终端实验台科学。 他们一直在进行不错的升级。 嗯，没错，AA（抗锯齿）技术的一个特点是，你会看到一些新发布的模型在几周内性能提升了五个百分点，或者
**EN**：frontier code. They added terminal bench science. Uh they keep making good upgrades. Um right and one of the things with AA is like you will see models that are getting released that are like five points better in a couple of weeks or

## [08:56]

**中文**：说，它很快就会饱和。 嗯，所以它就像一场比赛，我的意思是，你知道，它已经有两年历史了，而且已经有了五个版本，对吧，就是这样。 呃，其实我
**EN**：like uh it also gets saturated quite quickly. Um so it's a like a it's a race like >> I mean you know a is like 2 years old and it's been five versions right that's what it is. Uh I'm actually uh in

## [09:11]

**中文**：对前沿代码方面很感兴趣，因为我之前在前沿代码团队工作过。 我在 Cognition 公司将 Frontier Code 命名为嗯，我们当时的明确目标就是干掉
**EN**：interested on the frontier code side when uh so I was on the frontier code team. I named Frontier Code at Cognition. >> Um >> we were our explicit goal was to kill

## [09:21]

**中文**：Sweet Bench。 那就像 H1 一样，我知道我知道你是消费者。 你们就是目标受众，对吧？基本上，我们希望在报告时出现在该行项目中。 在
**EN**：Sweet Bench. That was like what H1 when >> I know I know >> you are the consumer. You were the target audience, right? There's basically we wanted to be in that line item when you report.

## [09:31]

**中文**：选择基准测试时，你最看重的是什么？因为还有很多其他的测试方法，对吧？ 那么你喜欢什么，又该如何决定呢？ 是的。 是的。 我的意思是，Frontier Code很棒，对吧？因为它的模型数量少于
**EN**：>> What matters to you when you're picking benchmarks cuz there was a bunch of others, right? So what what like and how do you decide? >> Yeah. Yeah. I mean frontier code is a great one right because it uh one models

## [09:42]

**中文**：50 个，而大多数模型的数量都少于 50 个，所以差距很大，有很大的发展空间。其次，这不仅仅是正确与否的问题。 还有其他标准，比如可合并性，比如如果一切都
**EN**：are where you know less than 50 most of the models right so there's a large gap >> uh large headroom. >> Second it's not just about correctness. You have other criteria like oh mergeability like if the everything is

## [09:55]

**中文**：正确，但可合并性为零，就像这样，嗯，这就是为什么付出更多努力并不意味着表现更好。 是的。 投入越多，情况反而可能越糟。 是的，经常会出现一些奇怪的情况，比如
**EN**：correct but the mergeability is zero like the right uh >> which is why higher effort doesn't mean higher performance. Yes. Higher effort in fact could become worse. Yes, often does you have the weird looking it's

## [10:07]

**中文**：氢气看起来更好，看起来不错，但我认为这是一个很好的基准，因为它是一个现实的甜蜜任务，不仅仅是正确性，而且你还在检查编写代码的人必须考虑的实际限制
**EN**：like this with hydrogen is is looking better looks good but I think it's a great benchmark because it's realistic sweet task not just correctness and you're also checking real constraints that people writing code have to think

## [10:22]

**中文**：。 所以，行为很重要。 是的您还有其他要求吗？所以，呃，如果说有什么的话，大多数基于正确性的值，例如终端本位科学，我给你举个例子，
**EN**：about. Um so behaviors matter. >> Yeah. >> Any other qualities that you would want? So uh if anything most vals that are correctness based for example terminal ben science I'll give you an example is

## [10:35]

**中文**：你知道终端本位科学中有很多现实世界的问题，如果你用蛮力求解，实际上几乎所有问题都可以解决。但是，如果你设定一个时间限制，比如说，嘿，你只有5分钟的时间来
**EN**：uh you know there are lots of real world problems in terminal benz science you can actually solve almost all of the problems if you brute force ah but now you have if you put a time constraint and say hey you only get 5 minutes you

## [10:49]

**中文**：解决这个问题，那么模型就需要认真思考解决它的最有效方法，所以我认为这些数字并不能反映真实情况。一旦你开始按不同的维度进行切分，例如按代码的行为或
**EN**：need to solve the problem then the model needs to really think about the most efficient solution to solve it >> so I think the numbers don't do justice. Once you start slicing by a different dimension like a behavior for code or

## [11:04]

**中文**：按科学问题的时间限制，那才是真正的考验。 这里面也包含一些个人偏好和口味因素，对吧？ 所以，可能有多个解决方案都能通过测试，但你会选择合并哪一个呢？ 是的
**EN**：time constraints for scientific problems, then that's the real test. >> There's a bit of preference and taste in there as well, right? So, you can have multiple solutions that pass tests, but which one would you merge, right?

## [11:16]

**中文**：。 是的。这是一个很有意思的新方向。 嗯，还有一点需要说明，你即将发表闭幕主题演讲。 呃，先简单介绍一下你要讲的内容。 我知道，当然，
**EN**：>> Yes. Yes. >> It's an interesting new axis. Um, one thing to take it to, you are about to give one of the closing keynotes. Uh, give a little precursor to what you're talking about. I think I know uh there's

## [11:27]

**中文**：本周的发布会肯定会有一些市场推广活动，我们真的必须这样做。但是，我想先给大家简单透露一下我们是如何进行训练后的，我会稍微谈谈我们需要完成哪些高难度任务，比如真正
**EN**：going to be some marketing of course with our launches this week uh we really have to but uh I wanted to give a little sneak peek of how we do post training and I talk a little bit about uh what hard tasks are required you know really

## [11:40]

**中文**：从扫荡式任务转向前沿代码式任务。我还会稍微谈谈为什么评分员现在需要做得更好，因为模型的功能非常强大，而且行为变得更加重要，因为模型会以
**EN**：moving away from sweepen style task to frontier code like tasks right I talk a little bit about why graders need to be much much better now that the models are very capable uh and behavior is even more important because the models are

## [11:54]

**中文**：许多有趣的方式作弊和欺骗。 所以，说实话，你真的需要好好想想如何调整模型以及如何教授它们，对吧？我想肯定有一些内容可以通过双击来查看，但这些内容不会出现在
**EN**：trying to cheat and deceive in many interesting ways. So, you really need to think about how you align the models and how you teach them to be honest, right? >> I guess there's a double click version of stuff that won't make it into the

## [12:06]

**中文**：演讲中。 但是，嗯，你知道，评分员到底出了什么问题？ 很多人都在研究环境，很多人都在努力帮助实验室规模的强化学习。 嗯，作为一项投资，你知道，我相信谷歌会对环保公司感兴趣，但是是
**EN**：talk. But, um, you know, what is wrong with graders? There's a lot of people doing environments, a lot of people trying to help lab scale RL. Um, as a call, you know, I'm sure Google would be interested in environment companies, but

## [12:20]

**中文**：什么让它们变得优秀呢？ 优秀评分员的必备素质是什么？ 你认为区分两者的黄金标准是什么是的，我的意思是，我们与很多这类RL 环境公司合作，而对我们来说，最重要的标准
**EN**：what makes them good? What makes graders good? What what is gold standard that you see that differentiates? >> Yeah, I mean we work with a lot of these RL environment companies and the biggest uh you know the biggest criteria for us

## [12:32]

**中文**：是拥有一支真正合格的团队，能够很好地使用模型并引导他们。嗯，很多任务都是基于现实世界的背景，但评分标准和任务都是人工生成的，对吧？ 嗯，我们希望
**EN**：is um a really qualified team of being able to use the models well prompt them. Uh a lot of these tasks are based on real world context but synthetically generated rubrics and synthetically generated tasks right. Um we want a fast

## [12:47]

**中文**：与他们建立快速的反馈机制。 所以我们希望找到一些能够与我们快速迭代的团队，因为如果周转时间过长，你知道，嗯，你其实并不想这样。另一个重要的方面是，如果你拥有相
**EN**：feedback loop with them. So we want some team we like teams that are able to iterate really fast with us because if there's a long turnaround time you know um you don't really and the other big thing is if you have a differentiated

## [12:59]

**中文**：对于其他团队的差异化优势，你知道，有人会来找我们说，嘿，我们拥有其他人没有的环境，因为我们购买了这些数据，或者获得了这个或那个的许可，这对我们来说很令人兴奋。与此同时，
**EN**：edge over others as you know somebody will come to us like hey we have these environments that nobody else has because we bought this data or we licensed this or that that's exciting for us

## [13:09]

**中文**：我们也在Kaggle平台上投入了大量资金，它已经从一个竞赛平台发展成为一个基准测试平台。我们正在与许多初创公司和公司合作，帮助他们
**EN**：>> maybe in parallel a bit we are also investing a lot on the Kaggle platform it has been evolving a lot from a competition's platform to become a benchmark platform H and we're working with many startups, many companies that

## [13:22]

**中文**：开源或使其基准测试更容易被访问。或许有些基准测试是私有的，但它们基本上提供了一种开放透明的方式来复制或查看不同模型
**EN**：want to open source or make their benchmarks more accessible out there. Maybe some of the benchmarks are private, but pretty much enable a open kind of transparent way to replicate or to see the results of different models

## [13:32]

**中文**：在不同难度和不同基准测试中的结果。 是的而且不仅限于金融、法律或某些代理用途。 但这里的想法是，一年之内，我们可以有
**EN**：across different hardnesses across different benchmarks. >> Yeah. >> And not just for finance or legal or certain agentic use case. But the idea here is that in one year we could have

## [13:42]

**中文**：1,000、2,000 甚至 10,000 个不同的基准，代表行业中实际发生的各种用例。 对于不同的研究实验室来说，这可能是一种有趣的优化
**EN**：1,000 2,000 maybe 10,000 different benchmarks representing the diversity of the use cases that are happening actually out there in the industry. And that could be an interesting way for different research labs to optimize to

## [13:55]

**中文**：爬山算法并了解人们如何使用现有模型的方法。 当然，还要特别感谢 Kaggle Ivan，如果你正在研究环境相关内容，可以联系他。 但是，你的转型过程非常成功。 我
**EN**：hill climb and to understand how people are using the models out there. And yes, shout out to Kaggle Ivan who you can reach out to if you're doing environments. But you've uh had a very successful progress of a transition. I

## [14:07]

**中文**：五年前就开始参加 Kaggle 的比赛了，现在又参加了 Bench Summit，你应该去看看他们做的演讲。但现实是，这并非营销，对吧？每个人不仅仅是在创建环境，基本上，如果你
**EN**：used to compete on kegle 5 years ago to now uh bench summit you should check out the talks that they did but the the reality was this is not marketing right uh everyone there was not just uh making environments it's also basically if you

## [14:20]

**中文**：看到一篇优秀的基准测试论文，它们都来自Kaggle 生态系统，而且看起来你们非常乐于合作，对吧？我的意思是，有趣的是，Kaggle 正在变成一个
**EN**：see a good benchmark paper they're in the Kaggle ecosystem and it seems like you're very open to collaboration there right >> I mean uh what's interesting also is Kaggle um becoming kind of a

## [14:34]

**中文**：民主化的平台，我认为人们真的把竞争性与“竞争性”联系在一起了。 我喜欢这种竞争氛围。 我们可以举办一些基准测试之类的比赛吗？ 真有这种东西吗？
**EN**：democratized platform I think people really associate the competitive Compitiveness. I like the competitiveness. Can we do uh competitions for benchmarks? Is there such a thing?

## [14:43]

**中文**：我们可以做到。 我也这么认为。 我认为传统的比赛更像是优化模型来完成特定任务，而现在我们正走向更加有趣的领域，例如训练后比赛，在这些比赛中，
**EN**：>> We can do that. I I think so. I think the traditional competitions were very like optimize a model to do a specific task and now we are going to very kind of fun arenas and more uh for example post-training competitions where you

## [14:58]

**中文**：模型在训练其他模型之后进行测试。所以我觉得我们可以聊得更有趣。 嗯，我试着……我试着创造一个评估技能，对吧？比如说，我正在和一位经纪人合作。 我遇到了一个问题，我想
**EN**：have models post training other models. So I think like we can get to more interesting. Well, I I try to I try to make a create eval skill, right? Like let's say I have uh I'm working on an agent. I run into what I think is about

## [15:11]

**中文**：尝试为此创建一个评估。非常难，因为大多数模型都会生成一个通过的评估结果。你希望它失败。 是的。 是的。 [笑声] 是的。
**EN**：let's try to create an eval for this. >> Very hard >> because it the most models will create an eval that passes. >> You want it to fail. >> Yeah. Yeah. [laughter] Yeah.

## [15:19]

**中文**：你肯定不希望它总是失败。 你希望它几乎失败。 是的。 就像只有一个bug，你知道它是可以解决的。 是的
**EN**：>> And you don't want it to fail all the time. You want it to almost fail. >> Yeah. >> With like one bug that like you know that that is solvable. >> Yeah.

## [15:26]

**中文**：呃，所以，我没有制作方面的技能。不，我的意思是，嗯。 呃，还没。 还没有等等，如何培训人们进行评估？ 那这
**EN**：>> Uh so no no skill for making. >> No, I mean I I Yeah. Uh not yet. Not yet. >> [laughter] >> Wait, how do you train people to do evals? Then

## [15:35]

**中文**：是一项很难的技能。 呃，你真的需要有很好的品味。 正如你所说，你需要了解模型遇到的困难是什么，对吧？ 你需要设定一个非常非常困难的任务，并且要对它的
**EN**：>> it's a hard uh it's a hard skill. Uh you really need to have good taste. You need to have a sense for what is hard for the models as you say, right? Like you really need to make really really hard task and you need to have a sense of how

## [15:48]

**中文**：持久性有所了解，因为如果你设定一个基准，那么这个基准很容易被简单地通过扩大进度的方式来解决。 是的。那没用。 我认为
**EN**：durable it's going to be because if you make a benchmark that's going to be solved in you know naively by just scaling the way the progress is happening. Yeah. >> That's not useful. I think there are

## [15:59]

**中文**：业内有些人品味很好，就像你说的，他们对模型的运作方式有理解或直觉，我称他们为某种意义上的“模型导师”，这些人被认为是最
**EN**：certain people in the industry that have a very good taste as you said like a understanding or intuition of how the models kind of work like I call them like model whisperers in some way >> and these people are think are the best

## [16:10]

**中文**：适合构建真正有趣的基准的人。有趣的是，你知道他们基本上就是和模型聊天最多或者使用模型最多的人。 有些人对新模型的发布有着非常敏锐的直觉，
**EN**：suited to build benchmarks that are actually like interesting. >> The the fun thing is you know they're the people that basically just chat with or use the models the most. Some people have really good intuition for as a new

## [16:20]

**中文**：几个小时就能摸清情况。人们喜欢在推特上对XYZ发表更糟糕的评论。 你知道，在某种程度上，就他们的使用场景而言，这确实不是一个重大进步，对吧。
**EN**：model drops you can figure out in hours. People love to go to Twitter and say oh so much worse on XYZ. And you know at some level like yes on their use case it is you know it's not it's not a major step up right.

## [16:33]

**中文**：是的，我觉得它仍然非常注重氛围。 我好像也加入了其中一些群组，对吧？ 我是谷歌可信测试人员团队的成员，是的，很多反馈都非常具有轶事性。
**EN**：Yeah, I I feel like it's still very vibes based. I'm in some of those groups, right? I'm in the the trusted testers group at Google and >> yeah, a lot of the feedback is very anecdotal.

## [16:43]

**中文**：我的意思是，我有一个关于这方面的问题想问你，因为你是强化学习在训练后处理方面的领导者很多基于氛围的优化都类似于 DPO偏好优化。模型如何响应？ 天气暖和吗？
**EN**：>> I mean, so I I have a question for you on this since you lead RL in post training. >> A lot of vibes based is like DPO preference optimization. What are the how does the model respond? Is it warm?

## [16:54]

**中文**：是直接的吗？ 嗯，另一方面，具体来说，你依赖于你展示的基准结果，它们代表了你所关心的东西，你如何平衡这两者呢？是的，
**EN**：Is it direct? Um and then there's the other side of like concretely you are rlinging on you know you show what benchmarks come out in the result they're proxy of what you care about how do you manage the two right

## [17:07]

**中文**：我的意思是，我认为我们正在努力找到这种平衡，我们必须找到有趣的方法将这些偏好融入训练体系中，对吧？比如，有人喜欢某些东西，这是一种真实的偏好，你知道，这是
**EN**：>> yeah I mean I think we are trying to strike that balance like we have to find interesting ways of bringing these preferences into the training regime right like somebody likes something that is a real preference you know and that's

## [17:19]

**中文**：一个真实的用户，如果很多用户喜欢某些方面，我们需要找到一种方法将其提炼回模型中。嗯，所以，我们训练的关键部分不仅在于具备相应能力的强化学习环境，还在于如何将
**EN**：a real user and if lots of users like certain aspects you we need to find a way to distill that back into the model. Um, so it is a critical part of what we train on is not just the RL environments with the capability, but how do you

## [17:34]

**中文**：偏好融入其中？ 你知道，写作风格就是一个很好的例子。你知道，人们真的很喜欢 Gemini 的写作风格，因为它与很多人习惯的 Claude 的写作风格
**EN**：inject the preference into that? You know, a good example is writing style. You know, people really like Gemini's writing style >> because it's different from claude writing style which a lot of people are

## [17:47]

**中文**：或 OpenAI 的写作风格不同。 所以这就像是第三种不同的风格，不知何故，你要么很喜欢它，要么就是因为它与众不同，它更简单，它与众不同。 您能谈谈智能体编码框架吗？
**EN**：used to or OpenAI writing style. So it's like a third different style and you somehow you you either like it a lot and you it's because it's different it's uh simpler it's uh um different. Can you talk about the agentic coding harness?

## [18:04]

**中文**：就像你在模型里装了反重力装置一样。嗯，我觉得Gemini 4 的一个有趣的例子是它的视频工具使用搜索类别。 基本上，YouTube仍然是视频
**EN**：Like you have anti-gravity in a model. Um an example that I thought was interesting with Gemini 4 was its video tool use search category. Basically you have YouTube um the model >> still number one for video

## [18:16]

**中文**：理解的第一模型。当然，我的意思是，你知道你也是这个平台的主人，但我认为这是你的团队在努力的方向，而且我认为这项工作没有得到应有的重视。 嗯，像这样的事情，有哪些环节是
**EN**：understanding. >> Of course I mean you know you are the [clears throat] you the platform as well but this is something that I'm assuming your team works on and I think it's underappreciated. Um what what goes into

## [18:25]

**中文**：人们不了解的呢？ 我的意思是，我要向Vun 和他的团队以及反重力技术致以崇高的敬意。嗯，对。 所以，他们在改进反重力技术方面取得了长足的进步。 呃，就像他们一直在发布新功能一样。
**EN**：something like this that people don't understand? I mean, I think huge shout out to Vun and team and anti-gravity. Um, right. So, they've been really on a tear with improving anti-gravity. Uh, like they've been shipping features.

## [18:38]

**中文**：他们实际上会对生产流程进行一些改动，我们与他们保持着密切的沟通，因为我们会从中学习，并将这些经验应用到培训中。正确的。 所以，嗯，反重力装置不是生产用的那种
**EN**：They actually make uh changes to the production harness and we're in close communication with them because we learn from that and put that into training. Right. So, um, >> is is anti-gravity not the production

## [18:50]

**中文**：安全带吗？这是。哦，确实如此。这是。 但是，呃，你肯定希望你训练的内容与生产环境中的内容尽可能接近。 所以我们和
**EN**：harness? >> It is. >> Oh, it is. >> It is. It is. But, uh, you want to have whatever you train on be close to what's in production. So we work

## [18:57]

**中文**：团队紧密合作，当他们改进那个工具时，我们也尝试在训练方面做出类似的改进，因为以前你们用的是 Gemini CLI，现在我觉得所有这些都整合到反重力里了，
**EN**：closely with team and when they improve that harness we're also trying to make similar improvements in training >> cuz you used to have the Gemini CLI and >> no I think all of that is converged into anti-gravity

## [19:08]

**中文**：而且大多数产品都统一使用反重力，对吧？是的，它有点像智能体，不仅仅是最难的，对吧？它就像是
**EN**：>> and it's unified anti-gravity under most products right >> yes >> it's kind of the agentic it's not just the hardest right it's like the aentic powerhouse behind like a bunch of

## [19:18]

**中文**：谷歌旗下众多不同工具背后的智能体动力源泉。嗯，好的，所以我得问一下，如果这个问题很奇怪你可以不回答，但我很好奇你们那边对反重力收购的看法，你知道，关于风帆冲浪的认知，
**EN**：different tools across Google >> yeah um okay so I I have to ask this you don't have to respond if it's weird but uh I'm curious what it looks like on your side the anti-gravity acquisition >> um you know the cognition about windsurf

## [19:33]

**中文**：风帆冲浪的剩余资产，但这也是一次非常有趣的收购，比如你对这个团队的什么感兴趣，以及它对后续训练有什么影响？我的意思是，它对我们来说是一股巨大的积极力量，对吧？
**EN**：uh the remaining assets of windsurf but it's also an very interesting acquisition like what interested you about the team and you know how has that affects post training I mean uh it's been a huge positive force for us right

## [19:45]

**中文**：因为首先，这是一个全新的界面，我们内部每个人都在使用，对吧？我们发布的不仅仅是一个外部界面，而且这个
**EN**：because one it's um a new surface that everyone internally is using right it's not just an external surface that we're shipping but >> the ID

## [19:56]

**中文**：界面的 ID 就是我编写代码的地方。 就是它。我的团队都在用它写代码。谷歌的10万名工程师都在用它写代码。他们要推出新产品来和大家已经习惯的谷歌IDE竞争，要知道我在
**EN**：The surface is what I code in. It's what all of my team codes in. It's what all of what 100,000 engineers at Google code in. And for them to come in and compete with the incumbent Google IDE that people are used to, like I've been at

## [20:10]

**中文**：谷歌工作了11年，其中10年都一直在用同一个谷歌IDE。对我来说，切换到反重力状态是非常有吸引力的。 除非有非常充分的理由，否则我不会改变主意。 到现在为止，几乎所有用户都已
**EN**：Google 11 years and I've used the same Google IDE for 10 of those years. And for me to switch to anti-gravity, it's a very compelling. It has to be very compelling for me to switch. And at this point, almost most users have switched

## [20:22]

**中文**：转而使用Yeah。 内部反重力机制。所以这可是件大事。现在，一旦每个人都在使用那个界面，你就会认真思考
**EN**：to using >> Yeah. the internal version of anti-gravity. >> So that's a huge deal. >> Now once you have everyone using that surface, then you really think about

## [20:33]

**中文**：人们喜欢什么，你知道，你会收集这些反馈，你会从用户和使用情况中学习，这使我们能够推进编码的前沿。 呃，因为之前我们的 ID 真的是像 Intelligj 之类的传统 ID
**EN**：what do people like, you know, you harvest that feedback, you learn from your users and the usage and it enables us to push the frontier of coding. Uh because previously our ID was really a traditional ID like uh uh Intelligj or

## [20:52]

**中文**：。 呃，它实际上只是用来编写补丁和提交补丁的。呃，但反重力其实是想先成为主体。 嗯，没错，它是为新时代而打造的。当我们准备发布新
**EN**：whatever. uh it's really only for writing patches and submitting patches. Uh but anti-gravity is really trying to be agent first. Um right so it's built for the new era >> and when we get ready to release new

## [21:07]

**中文**：模型时，正如你刚才所说，我们有 10 万名工程师，对吧？ 也就是说，我们有10 万人随时准备为Vantravity 的模型进行团队协作。 Vantravity 的团队协作机制非常强大，我们能够获得关于
**EN**：models uh as you were saying like we have 100,000 engineers right so we have 100,000 people ready to team food the models uh vantravity and it's like a extremely powerful team food mechanics like the amount of feedback we get about

## [21:20]

**中文**：模型行为和预期结果的大量反馈，这使我们能够快速迭代许多不同的候选模型。我们不一定需要将模型发布出去才能获得高质量的反馈。 是的，
**EN**：the model behaviors expectations is quite incredible and that allows us to iterate very quickly over many different candidates uh we don't need to get the models out there necessarily to get very high quality feedback. Yeah, there's a

## [21:33]

**中文**：关于模型和框架代码训练，人们有很多争论。嗯。我觉得一方面你应该在自己的工具中使用它，但另一方面，这也会让你的模型更难
**EN**：lot of of noise that people make about model and harness code training. >> Mhm. >> I feel like one obviously you should use that in your own tooling, but then also it's going to make your model harder to

## [21:45]

**中文**：与其他线束集成，对吧？这里面存在权衡取舍。 是的，有。 嗯，你说得完全正确。 我们希望 Gemini 能与世界上所有可能的安全带兼容。我还
**EN**：integrate with other harnesses, right? There's a trade-off here. >> Yeah, there is. Uh, and you're absolutely right. We want Gemini to work on every harness possible in the world. I

## [21:55]

**中文**：可以再多说几句。 所以，我们主要想确保Gemini 能与您日常使用的工具良好兼容，对吗？ 就像我们不希望每个人都使用 KAS、ADK 或 Anti-Gravity 一样，
**EN**：>> I can comment a bit more on this. So, pretty much we want to make sure that Gemini works well in the tools that you use in your day-to-day, right? Like the same way we don't want everyone to be using KAS or ADK or anti-gravity like

## [22:06]

**中文**：我们正在与开放云合作，与 Hermes 合作，使用开放代码，我们一直在进行合作，我们提交PR，你可以去看看他们的GitHub 仓库，我们直接贡献代码，所以我们希望确保我们能够与
**EN**：we're working with open cloud we are working with open code with Hermes we have ongoing collaborations we are doing PRs you can go and look at the at their GitHub repos we are contributing directly so we want to make sure that we

## [22:17]

**中文**：整个行业良好合作，而不仅仅是与我们正在发布的工具合作。所以你们超越了刚才提到的模型框架代码设计，你们深入到硬件代码设计，你们也有自己的 TPU，
**EN**：work well across the industry not just with the tools that we're shipping so >> you guys go past just you talked about you know model harness code design you go down hardware code design uh you also have your own TPUs

## [22:29]

**中文**：TPU，呃，说到面试。嗯，关于这种垂直整合模式，你有什么有趣的地方想补充说明吗？这是否涉及到训练后方面的问题？ 哦，是的，你知道，我们
**EN**：>> TPUs uh to bring up the interviews. >> Um, anything interesting you want to note there about being that vertically integrated. Does this touch the post training side? Oh yeah, we you know we

## [22:40]

**中文**：是垂直整合的，这是一个巨大的优势，它使我们能够规划很多事情，比如你可以思考下一代芯片会是什么样子，你知道它的占地面积
**EN**：are vertically integrated and that's a massive strength and it lets us plan a lot of things like you know you can think about you know what the next generation chip is going to look like and you know what the uh footprint is

## [22:54]

**中文**：会是什么样子，你可以提前规划，比如，对于竞争对手的芯片，我实际上不知道，一旦它发布，我就会知道它会是什么样子。 所以，提前计划的能力非常重要。 此外，我们公司
**EN**：going to look like and you can plan ahead like uh really for a competitor chip I actually don't know like once it's released I'll know what what it's going to look like. So that ability to plan ahead is quite important. Also, we

## [23:07]

**中文**：内部也有专家负责芯片的研发和制造。 所以，他们可以最大限度地优化这些芯片的性能。嗯，对。 所以，我认为这是谷歌拥有的巨大优势，而且这种优势也延伸到了 Yema
**EN**：have the experts building the chip inhouse. So, they can optimize the heck out of the performance of those chips. Um, right. So, I think it's a huge advantage that uh Google has >> and that goes all the way down to Yema

## [23:20]

**中文**：。 因此，当我们开发 GMA 时，我们所做的架构是与 Pixel 团队和 Android 团队共同设计的，例如，以优化电池效率的方式进行设计。 所以，这些都是我们在所有尺寸的产品中都会非常仔细地检查的因素
**EN**：as well. So, when we work on GMA, the architecture that we do is co-designed with the Pixel team, with Android team in ways that optimize for battery efficiency for example. So, those are things that we look very closely across

## [23:31]

**中文**：。 是的，我想重点介绍一下 Gemma 3N，它引入了层卸载技术。 这是逐层嵌入吗？ 是的。 嗯，我认为每个人都应该
**EN**：all the all the sizes. Yeah, I want to highlight Gemma 3N uh which introduced layer offloading. Is it >> per layer embedding? >> Yeah. And um I think those kind of efficiency gains everyone should adopt

## [23:42]

**中文**：立即在整个开放模型堆栈中采用这种效率提升，我不知道为什么他们还没有这样做。 他们现在效率很高，就像你知道的，随着你添加了多少个活动参数，效率的概念就变得非常有效。
**EN**：immediately across the entire open model stack and I don't know why they haven't done it. they have efficient uh right now there's like you know with how many active parameters you added the concept of efficient effective effective

## [23:54]

**中文**：所以基本上，E2B 和 E4B 模型（即在 Pixel手机或最先进的Android 手机上运行的模型）都使用了 PL（每层嵌入），是的，它针对手机使用场景进行了非常优化，因此
**EN**：>> so pretty much the E2B and E4B which are the models that are running in a pixel phone or in the most advanced kind of Android phones uh those are using the PL per layer embedding uh and yeah it's very optimized for phone use cases so

## [24:06]

**中文**：它们不一定适用于笔记本电脑，更有助于部署、服务器端扩展和批量推理。对了，我推荐一个 Omar 在 AIE London 的播客。 我们讨论过这个问题。 就是在这个时候，也就是这件事
**EN**：they are necessarily for a laptop is more helpful for deployment server side scaling uh batch inference but uh yeah >> you I'll plug a podcast with Omar at AIE London. We talked about this. This is when

## [24:20]

**中文**：发生的时候。 虽然年代久远，但实际上这是发布几周后的照片。 是的。 在遥远的2026年4月。嗯，是的。 那么，就像进行温度
**EN**：>> this is when this came out. So old old but we actually >> this was one a few weeks after the launch. >> Yeah. In the ancient days of April 2026. >> Um yeah. So and just as a temperature

## [24:32]

**中文**：检查一样，相同的主机训练堆栈是否适用于所有规模？ 是的嗯，是的。摩洛哥坚果油、氢气、Gemma。 是的
**EN**：check is does the same host training stack apply across all sizes? >> Yeah. >> Uh yeah. >> Argan, hydrogen, Gemma. >> Yeah.

## [24:39]

**中文**：哇。 是的。 我的意思是，我们与Jama 团队密切合作。 我的意思是，呃，他们的日程安排确实不一样，呃，明白，是的，但是，呃，培训后的流程是一样的，我们会
**EN**：>> Wow. >> Yeah. I mean the we work closely with the Jama team. I mean uh and they actually are on a different schedule uh right understand yeah but uh it's the same post training recipe and we

## [24:53]

**中文**：密切合作，讨论任何适用于更大规模的有趣的培训后事项。我想到的一点，你不必对此过多评论，就是安全问题。呃，当你处于模型的最前沿，
**EN**：collaborate closely >> any interesting post- training stuff that applies at larger scale the one that comes to mind which you don't have to super comment on is safety um when you're at the frontier frontier of

## [25:04]

**中文**：并且连续几个小时、几天、几周的时间监控情况时，你知道，是否发生过安全事故？我的意思是，在训练前沿模型之后，安全性和可靠性就显得尤为重要
**EN**：models and you're rlinging for hours days weeks uh monitoring what's going on any you know there have been safety incidents any anything there? >> I mean uh safety and security are big when you're post training the frontier

## [25:18]

**中文**：。 呃，你们的基础设施也需要加固。 你知道，很多人会嘲笑谷歌，比如，嘿，你又没犯什么重罪，你的东西又没从沙盒里逃出来。 这是因为我们把
**EN**：models. Uh your infrastructure needs to be hardened as well. Uh you know a lot of people make fun of Google's like hey you're not committing any felonies like your things are not escaping out of sandboxes. It's because we designed

## [25:31]

**中文**：沙盒设计得非常完善，所以问题不会逃出沙盒。你肯定接触过 Kubernetes、Borg 等等这些东西。 所以我觉得你的 RL 基础设施以及你如何看待沙盒环境都非常重要。
**EN**：sandboxes quite well so things don't escape a sandbox. >> You've been in you know Kubernetes and Borg and all that. So I think that's quite important your RL infrastructure and uh how you think about the sandbox.

## [25:44]

**中文**：是的，重罪审判席就是一张审判席。 我想说的是，我从所有接受过培训的领导者那里都听到一个共同的反馈，那就是他们开始遇到基础设施CPU 短缺的问题，而不仅仅是 TPU 短缺。 我的意思是，如果
**EN**：>> Yeah, the felony bench is a bench. I I will say like uh one consistent thing I'm hearing from all the post training leaders that I talked to is they're starting to run into shortages of infra >> CPU shortage, not just TPU. I mean TPU

## [25:58]

**中文**：你拥有无限的 CPU，那么你也就拥有无限的、功能上无限的 TPU。我认为也有一些实验可以转化为推理方面的节省，对吧？ 举个例子，我们昨天就做出了糟糕的决定
**EN**：you have infinite CPU, >> you have infinite >> functionally infinite TPU. >> I think there are experiments that also translate to inference savings, right? So for example, we just shite decisions

## [26:08]

**中文**：。 它就像一个多模型，完全是多模型。 所以它能理解视频，例如视频、音频等等。事实上，目前许多使用类似手电筒模型的人可能会转而使用 Gemini
**EN**：yesterday. It's like a multimodel fully multimodel. So it understands video for example, video, audio, so on. And actually many people that are at the moment using like flashlight models could switch potentially to a Gemini

## [26:20]

**中文**：决策模型来处理许多评分或决策类任务，这可能会节省大量的计算资源。 这只是一个例子，但许多此类研究实验最终也能转化为
**EN**：decisions model for many of these scoring or decision- like tasks which could potentially save quite a bit of compute. And I mean this is just one example, but many of these research experiments end up converting to

## [26:30]

**中文**：推理方面的节省。 我认为你们正处于一个有趣的领域，很多人不愿意尝试前沿技术，他们看到 Jev和决策模型，或者你知道的 System One 模型，都不会采用。 现在你们
**EN**：inference savings as well. I think I think you guys are in an interesting space where a lot of people will not try stuff at the edge and they'll see Jev and decision models or you know system one models not adopt it and now you have

## [26:43]

**中文**：发布了决策 API，你知道，你看到什么有趣的东西了吗？关于决策模型，你有什么想说的吗？或者说，它有点像个实验？我会说它是一种预览模型，而不是
**EN**：put out your decisions API uh you know anything interesting you see anything you want to comment about decision models or >> it's a bit of a experiment I would say it's a kind of a preview model it's not

## [26:53]

**中文**：正式发布的模型，所以它更多的是为了了解行业的实际需求。我们看到了一些非常有趣的初步结果，有很多 One Piece，谷歌内部很多不同的团队，谷歌搜索，还有一些
**EN**：a GA model so it's more to see what's the actual need out there in the industry we are seeing some very interesting initial results there is tons of one piece so many different teams at Google uh Google search some

## [27:04]

**中文**：实验室团队已经在生产环境中使用这个模型了。我们看到了内部和外部的关注。DeepMind One 模型最有趣的地方在于它是一个完全多模型的模型，所以
**EN**：teams in labs that are actually using this model in production already we have seen both internal and external interests uh and the model the the interesting aspect of the deep mind one is that it's a fully multimodel one so

## [27:15]

**中文**：它可以分析 PDF，可以理解视频、音频等等。这就像主要……主要功能。嗯，我想……在培训方面，TypeSafe 的营销标语之一是他们有
**EN**：it can do analysis of PDFs it can understand video audio and so on so that's like the main uh the main ankle >> u well so so I guess uh on the post training side one of the marketing taglines of type safe is that they have

## [27:29]

**中文**：RLCD 嗯，我觉得这是培训后一个有趣的问题，比如它到底有什么用，还是只是市场营销校准？我确实认为它和logits不一样，对吧？任何
**EN**：RLCD Um I think that's the interesting question in the post training like is there anything there or is it just marketing calibration I do think uh is different from logits >> right and this was anyone who

## [27:44]

**中文**：了解logits的人都很清楚它们的区别，但我认为人们对如何改进置信度校准的理解还不够深入。我们当然想要校准置信度，这是我们在
**EN**：understands logits is well understood the difference but I think it's uh it's less understood how do you improve calibration of confidence >> and surely we want to calibrate confidence is is a topic we've covered

## [27:56]

**中文**：过去三年里在播客中讨论过的话题，这些人是第一个真正尝试校准的人。我不知道是否有我们可以借鉴的先前研究。 对于LLM 来说，校准非常重要，因为它
**EN**：in on the podcast the last 3 years these guys were the first one to actually even try I I don't know if there's [clears throat] like prior research that we can draw on. I the calibration for LLMs is quite important because it

## [28:08]

**中文**：实际上取决于模型在强化学习中的探索方式。强化学习是一个探索问题，你需要探索各种轨迹才能获得奖励。因此，模型的自校准非常重要。
**EN**：really hinges on you know how the model even explores in RL right like RL is an exploration problem like you need to explore uh end trajectories you get some reward so the model being self-calibrated is quite important and

## [28:22]

**中文**：为此，在我们的训练后处理方案中，我们关注模型的校准情况，关注它们是否具有合适的置信水平。你既不想对自己的答案过于自信，也不想完全放弃
**EN**：to that end in our post training recipe we care about the models being calibrated we care about them being having the right confidence level right you don't want to be too overconfident in your answer at the same time you

## [28:34]

**中文**：。 是的惊人的。 梅尔文，你的演讲，你的主题演讲，还有几分钟就要开始了。 我们得把你弄出去。好的。 谢谢。
**EN**：don't want to punt on everything. >> Yeah. >> Awesome. Well, Melvin, your talk, your keynote is in a few minutes. We got to get you out of here. >> Okay. Thank you.

## [28:43]

**中文**：恭喜你！ 恭喜你们举办了这么多午餐会。 期待更多。 呃，我们再做最后一次宣传。 你知道，你正在做海豚杰玛。 [笑声]我们需要狗狗币杰玛，伙计。嗯，我们会做的，《吸血鬼日记》。 我们将提供所有
**EN**：>> Congrats on Yeah. Congrats on all the lunches. Looking forward to more. Uh we we'll make one last plug. You know, you're doing Dolphin Gemma. [laughter] We need Doge Gemma, man. >> Uh we'll do it TVD. We will provide all

## [28:53]

**中文**：树皮到文字的标签。好的。 谢谢。太感谢了。
**EN**：the bark to text labels. >> All right. Thank you. >> Thank you so much.
