Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 638AE606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FRnkRAnH
Received: by kanga.kvack.org (Postfix)
	id 6A3AA6B05B3; Wed,  9 Dec 2026 01:28:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 653806B05B4; Wed,  9 Dec 2026 01:28:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 543416B05B7; Wed,  9 Dec 2026 01:28:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2C94E6B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:28:21 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A5197A7B65
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:28:20 +0000 (UTC)
X-FDA: 85523465160.24.05A509F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1A5FD1A0012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:28:18 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FRnkRAnH;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796797699;
	b=APYQB77GqHntnhTZcIPu+hvcS/hokDb5dA2s6HG45OvdgI+boes7pekZQysAW+0vJcaWVx
	U0Tgp0cOvM0x22TYh+ZVUUdQte9Rgq++bP1DLQlJplhE1JolZWmo0yCrMT117X7Y4uzehy
	e5fqJX2kMrdhDxOpCgaHwYsENIUMUAQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796797699;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6W7GIvT4YPw6fTa3YYh90lURv3teONnLKUPcMkaJrxo=;
	b=xjkfFxt+FPyIjftWGsfLG6IJ6UjI+5LP/a5Ebwq6vn3mI6vexrr+Reu4s45a+VXFShFytD
	3Cg1q1/gZBv9bj5yh+muXkUWTSHX+zJGvzSOlE+yzXQSIx0Q0DOjmQ1W/g+aAfxpL6AL4l
	cS8OBWX6OSsGBB45DWaOhaq4YSxrxxg=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FRnkRAnH;
	spf=pass (imf19.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9117661170;
	Wed,  9 Dec 2026 06:28:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94AED1F00936;
	Wed,  9 Dec 2026 06:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796797698;
	bh=6W7GIvT4YPw6fTa3YYh90lURv3teONnLKUPcMkaJrxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FRnkRAnHtpd1kZfgs2xcFDVBQqgnBdRHKEf/qDmuuLuKgnpCpqIlJEDa6yak9vIgJ
	 PDod6YwWd24CBiEv7VZZvPX4Yt26XQh7sNMXznbSKOiMFcCkjIwUdOON1DYSgnfwro
	 jXZPtNgtiVVnvDeZntveT60Tzrg09J2121F05oy1p0/jfXmdPMnFB6duO+RxbbJEfm
	 fMaYbWrMfcj9Gc6WEUyfyftEE7WtcWWhikxydlz12QSahoSHTe3TWJuUCH8huI/0MM
	 czQ9kbf5BVF96njJSSA67zW8Zk45fP5JkZZ2nB2uh2FlburykIgG15AquBf6p2CoaV
	 4UNJ9wbWJsU2w==
From: SJ Park <sj@kernel.org>
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	Bharata B Rao <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-mm@kvack.org,
	linux-cxl@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	damon@lists.linux.dev
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Tue,  8 Dec 2026 22:28:04 -0800
Message-ID: <20261209062805.92250-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209054944.88433-1-ravis.opensrc@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1A5FD1A0012
X-Stat-Signature: 51cw4a6fnxco9upddp9owrakdw4ws1ru
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796797698-785048
X-HE-Meta: U2FsdGVkX1+u275fOt+mlKc5szFiyxzNK3N/U+RpG6cbDwJM3NA2cYYsYkjexkRMc0lNVAlEoySd+xOpXdEdSPxZvgy590xQjLApzeKet/4lQTpSojWSKim/tc3ad7eejWvZ6dsXAmgflDoksJ8DyN7Mm6HC8z2IIu+2M/KLC+ArVmwdawl0QPA4B9P4UdqPNktcOVl+1QtV+wzhNuhFM5XjjNh4u6DQDeq3xPDJVSCtxFK06lPVjRm73xMM0wq+LJjOZGD2jdSwW4XcTbhkrbYwksDRUUZU2ZyyNxryPTonL1gaM5x77eXfapw/bTZkbS30lg2RoDhvttyh3j0KffmTFiUJZmu839xLbGQtEfEsEzMoC8DGDbV2f2mndCCedarU5cD6QsWdwueebirzhDzE72FZGiA8Di6vFvG1vM4f9rVwNENoPCzkABJZpb88b4agSXu7IyrIPrv6MU/Af1Idlec3r1snrU9xJIiBiPHUeyfklIBZbi9KWmapuKAzsdFINMlXI+N293kSrBwFRIHNC8CbAig0q+eq0fvUrDwlLNOllXVK5oImbCRteJONfpbkNd2QAod9FlxoYih80CtJakyanYuD6S9sAaakUsWI9WI2i8fejGNAIvOiGapMBWL5lUL3rgcRgiHeGIuY3fcvgIbv7dKCu6U5GXWaHD/kGwr0Qao+r0BBzC/+JMQ2uYqDLCoQLr/ypIxs/nJIdHtlyeLc9XXJBfrpLhT09eP2Fmh7j1TI7GBeVRuOguSa/xX05xmUilcVpny7SdNKbJQCBlfpCUFrHRZV959hjOMOCs/OKxZHvjVzOoEv+jsQGT/q0DskA351Tz0h1b85KQd+00FyTXvdf/odw+HzSVg5XI2W+ivQSh8qU8qWeLqBsy58X9DDH+euIMoNnP4OOxsMWIjtX9KQNGGdQMZFbYuTzJ278qOip3xqNTZOQk7umhmhcMlxifeSRP1TUh4
 eSabIjFi
 a4po3HGpWyBOfoxNzSTYgPkl8z5W11SHdg8kiw7DERWXEYusKrM2Km7DckLm+7ScH7FMulJ+AbqUM1AqDb9YXXKuc9OnCnMsQ0Ebx+9zb5xOv93jUC5QCjSJVTKjjgl7eqigAeuMvXjizFx+V7EFjs44Afp0bklAo03XMeONJ05xZbfoP5ZyI/g0ffWJqlbarDk37aWfpYx8+C7u4evOeKAzUWWI9KXam+A5yVVqXCR3WMLO3molIG9mCgVb/IrRPVHqYwZaGotYXJAVNkB6VvCYwW16hbToViOBY8sPkv3uYEUnH+9ZcShKkQHvRJkVyBs/CBiDxbhp8W2eksmAX6/yuu2D1XrWSse8vdnR5P8qHYBXANalStLgWi0Yova8qYzprpFoCPi8+mmgmC8qy/T1qjW0pZlXmED/7SVBOvQUGvul2aDGwjpL7gk/G8SVd6684K/rTqHSqqW0WEgPvPEZlWLR9sgIZv2xKoywPfIJNUj5tU/4TlxtJ15UwSGBWnqWGF7MutiwpMAzARzVEH0pDQMRJd0zrpByvTugxHQhZH/+1AXIh++Fmzkt28iP7anCL6/NfAnaq+Ayhc5VmHhb6OLwBQnxP0Ugu
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ravi,

On Tue,  8 Dec 2026 21:49:44 -0800 Ravi Jonnalagadda <ravis.opensrc@gmail.com> wrote:

[...]
> - SJ: your plan leaves AMD IBS, Intel PEBS and ARM SPE to milestone
>   3 [5]. The user-report series [7] has now landed in mm-unstable.
>   Your guidance would help us plan: should the hardware sampler
>   work (CHMU, IBS, PEBS and SPE) wait for milestone 1 to land, or
>   continue in parallel?

Thank you for giving me a chance to clarify this, Ravi.

For people who might not familiar with the ongoing roadmap, let me briefly
summarize the roadmap plan and the status first.  We plan to extend DAMON for
primitives other than page table Accessed-bits, such as AMD IBS, with three
milestones.

The first two milestones are for developing an infrastructure that we can
commonly use for non Accessed-bit features based extension.  In addition to the
infrastructure, it will also provide an example of non-accessed bit based
extension.  I'm working on the implementation of the first two milestones.  The
community is providing feedback and reviews of the patches.

We already completed the milestone 1, and I'm currently working on the
milestone 2 implementation.  User-report series that Ravi has mentioned above
is a part of milestone 2.  I'd call it milestone 1.5.  As also Ravi mentioned,
it is already in mm.git, so I consider milestone 1.5 is nearly done.  I'm
doing the remaining milestone 2 implementation.  Once it is done (ETA:
LSFMMBPF'27), we can start milestone 3.

Milestone 3 is for continued and parallel work for the extensions.  We put it
after the milestone 2 because we believe the milestone 2 will deliver a common
infrastructure for the extensions, with an example of its usage.

So I'd suggest you to continue prototyping and RFC implementations of the
extensions for you, without waiting for milestone 2, as needed.  Nonetheless
I'd suggest to develope non-RFC versions after milestone 2, on top of the
infrastructure that will be delivered by the milestone 2.

Of course plans and schedules can always be adapted as needed.

Please feel free to ask questions and add comments.

> 
> Thanks,
> Ravi
> 
> [1] https://lore.kernel.org/linux-cxl/20241121101845.1815660-1-Jonathan.Cameron@huawei.com/
> [2] https://lore.kernel.org/20261005-damon-perf-rfc-v3-send-2026-10-03-v4-0-b03452e137f3@gmail.com/
> [3] https://lore.kernel.org/linux-perf-users/20261009160010.1829642-1-kunwu.chan@gmail.com/
> [4] https://github.com/ravis-opensrc/CXL-CHMU
> [5] https://lore.kernel.org/20261115205305.99823-1-sj@kernel.org/
> [6] https://lore.kernel.org/damon/20260816142222.689624-1-kunwu.chan@linux.dev/
> [7] https://lore.kernel.org/20261124153636.91854-1-sj@kernel.org/


Thanks,
SJ

