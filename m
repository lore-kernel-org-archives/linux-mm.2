Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A990606A336
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 01:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tNEDpo/M
Received: by kanga.kvack.org (Postfix)
	id D4C1B6B00EF; Sun,  6 Dec 2026 20:05:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFCC96B05B0; Sun,  6 Dec 2026 20:05:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C12946B05B1; Sun,  6 Dec 2026 20:05:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 991106B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 20:05:34 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 0439280880
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:05:33 +0000 (UTC)
X-FDA: 85515394188.18.2855968
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4442314000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:05:29 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="tNEDpo/M";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf23.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796605532;
	b=nwWjwPIeVoV4uy7i8yMpENUV4/UdMs8avuKPR5uCfo/IgPwW88MepKprhY5+SZFXNN8tt+
	34MGLYJOs42hhEF8CVQACA6lqyMYIpQcdMZZwwR4bZpkx5dNnLC+AtnkMlYVjRLWigmUKg
	Fw0TjJIYW2bN7xO9BnS0nHaz2SAmSrk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796605532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k0Hu2vPhf0vgAJTk7iHi6GaPdr7rli4BSDVCo/xcZTk=;
	b=po8ljjfDluVYtWUuRFXQF8h2qRf58QWcQJldyYFlqf9cLVgFbEoynR5recPSNReXVfPETn
	NT1bN9fKUAshZ0y0WNInzUEmsDREeoBQPdu21+4PO/1QTJfXsLyTZc8rDIMsyQY8X4PZBK
	0imEkvP8aWXpLvJVL2Qzg1h60RJZyFE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="tNEDpo/M";
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf23.hostedemail.com: domain of jiangtianfeng@linux.alibaba.com designates 115.124.30.110 as permitted sender) smtp.mailfrom=jiangtianfeng@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796605525; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=k0Hu2vPhf0vgAJTk7iHi6GaPdr7rli4BSDVCo/xcZTk=;
	b=tNEDpo/MxNVhe6VCY8kGlrVIXhgFgRxJNwnvA+JOAmL1rQERT8xKdNmxyZZ+zIrpE2+x5h3V1x7StH51U3R3+MGZSqyEl/BfzpmfCP+Aj+n6xuRTrOgePAsAYZTWQuDbYjih1uJ7KSB39YLr8UvlWZsn3kxa9SIFPlGJCe4EB1Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=42;SR=0;TI=SMTPD_---0XGMmlRm_1796605513;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGMmlRm_1796605513 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 09:05:23 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Shivank Garg <shivankg@amd.com>
Cc: david.laight.linux@gmail.com,
	torvalds@linuxfoundation.org,
	ying.huang@linux.alibaba.com,
	Hrushikesh.Salunke@amd.com,
	usama.arif@linux.dev,
	ryan.roberts@arm.com,
	david@kernel.org,
	mhocko@suse.com,
	pfalcato@suse.de,
	tglx@kernel.org,
	rientjes@google.com,
	lance.yang@linux.dev,
	peterz@infradead.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	bharata@amd.com,
	tianruidong@linux.alibaba.com,
	x86@kernel.org,
	bp@alien8.de,
	rppt@kernel.org,
	baolin.wang@linux.alibaba.com,
	dev.jain@arm.com,
	surenb@google.com,
	nhuhuan@google.com,
	will@kernel.org,
	hpa@zytor.com,
	mingo@redhat.com,
	nico.pache@linux.dev,
	baohua@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ziy@nvidia.com,
	vbabka@kernel.org,
	tejavojjala@google.com,
	ankur.a.arora@oracle.com,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	kas@kernel.org,
	dave.hansen@linux.intel.com,
	ljs@kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH v4 1/6] mm/highmem: introduce copy_mc_can_batch() and __copy_mc_pages()
Date: Mon,  7 Dec 2026 09:05:11 +0800
Message-ID: <20261207010511.4091411-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
References: <20261201-batpagecopy-v4-1-dd82a573e573@amd.com> <20261204034522.302814-1-jiangtianfeng@linux.alibaba.com> <d070009c356f7c7093555f1950efff19197285bb.camel@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4442314000C
X-Stat-Signature: pikxabui87eqk4huk1stjmemjjpazgms
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796605529-190420
X-HE-Meta: U2FsdGVkX18ApsrZgb+ExtouyqUaP9BRc2U9aQY+Fr7g5oNt8cw2QcTODADTXmFEsyEAzeEeoySiOS++iRBjNcta0HGj5rvijxBAN6RFezXFhXdKg3+MkruD6NKzC0HA2Lhs2Lc/mGV9i3+qTZfQnF6gCwzhrH1ePCmbnelhGuiYo7j0/nEvqIz2r2r2vHaUZ2PtjjGPfP52cW+kZf95Kzw3VtEs50UIHdzQJIYywp8pkcKqAd1G6xWf0TFviVBJa0E6JPxXeEeQRRpwmjtL9KaMvUZVcS21xdebmIINbk/6O6gGfizu9qNYJCkbjKBAhoKHUywVW5SWDe7sXuhKZc9grJbJ23116ChPWzGm2PP2BRYEHlyI2epwcpG5BfvfJiNjuzX26/fo9pjXbgPW8+eh1JIZhb4+jYMJrOuei0DPpwhvSfclfZ0kBKU1GNhFer2LGsGHN1HirU9/gPkziQNpHEf+ze7IjTQxL4+RuvMiyrpS7vYSzi+9DrMEANR7urc2xY8gDrFDjhV4INr7KNLWp0Bn3KuQxebHvXqrX+4EPfN74zZ1BD3a5MWAAl9n9GJkewxxc20MivNQUGogjUktdPFjWeu2azLZCXkWDe2Aq0OhuBh77wAtQN2Q3RXorLd4EhIitfVEvgGT/RUy/Ng7pzslHbWegR+znIyp0r0FJL3p4hgxgm8AB7BFCV+27Wc22SoLi013Os5hpGMlE0H/1WcKPJeBMnYOnvqdm48fFL8cQdNcUVEHbYeoH4+lyHMwc0OzwEnDEr/MXu8txgTyUxWhd7GBCGKqvwmC9xMOic0l8nXEiArDPCMgjRoPFpZXLds9HTp0cfRyKDWGT8Hsfb5bOE11zv4OiPsHR2ri6+OC6jygFlhXA6H4fVOuiuHHy0yVQZ7UGiDh5acX/3RSPbbKndqEqy11T6/7zNRFpYN4ThOTaXWKpBXE6UAvGxxW2ZSgJSCUsP4zedi
 B2e2V5q8
 QelYY6+yUrNlX3gmRsReDztCW4ppCdO7yJy3xVwajyvpGzkkFvcO16R+9AX9+F25qPWrG8xqNx1xKTRZU9vRmwMlCPV75HG+7PBTDIBPGKVDFQyLWNpLo6z8EVobxc8YmOXHD+sKsPNqCZ0YG20N63xup5PLECnuy8dBOleOT/XdRe1dBhzWhUxos+ovdOlLuGgOLxl94OIlAvWFASSLvWpQsQcTB5G0avarEXYNzq5pmFo4oMQhNYyWxKhJeTdq19vpnAOBxP/jPL5cDYD0etlNJPYK+QR5d0Tiy5DGlwS95yn+UtDrT9NrO0uaLZFzysajHSOpIedma/2p453Yr/wWBb1e/Z7LiosUlmOTMKKo8WfkSDwv/0+HvHtSy6CV+O6NRw5VcvriiuV6O+OKdf/NcE0f1kIcLUmurs1muHGtvsFI0xsa9dD/kEVJrenVerb7aJs34kouT3o9/+QDr3MxtxAPZoNzEIXQasG2VaFjbwSIc6nQijswf5sf0HhGKDxBTJVBx5G/X9XM6cya/bRESowumcyAps3gxq7LRNnCrnDE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shivank,

Thanks. Reusing __HAVE_ARCH_COPY_MC{_USER}_HIGHPAGE is cleaner than a
new Kconfig symbol, and I am happy to go with your version.

Checked against the arm64 series:

  https://lore.kernel.org/all/20261205012435.1406255-1-jiangtianfeng@linux.alibaba.com/

  - 6/9 "arm64: support copy_mc_[user]_highpage()" defines both
    macros in arch/arm64/include/asm/page.h, under
    #ifdef CONFIG_ARCH_HAS_COPY_MC. Nothing else in the tree defines
    them, so x86-64 and ppc64 keep the fast path with no change, as
    you said.

  - The same 6/9 also adds the #ifndef __HAVE_ARCH_COPY_MC_HIGHPAGE
    and #ifndef __HAVE_ARCH_COPY_MC_USER_HIGHPAGE guards around the
    generic copy_mc_highpage() and copy_mc_user_highpage() in
    include/linux/highmem.h, and it is the patch that selects
    ARCH_HAS_COPY_MC on arm64. So the macro, the guards and the
    Kconfig select arrive together; there is no window where arm64
    has ARCH_HAS_COPY_MC but not the macros.

  - With those guards in place there is no reverse gap either: an
    architecture that provides its own copy_mc_highpage() has to
    define __HAVE_ARCH_COPY_MC_HIGHPAGE, otherwise the generic static
    inline and the arch version are both defined and the build
    fails.

  - include/linux/highmem.h reaches arch/arm64/include/asm/page.h
    through linux/mm.h, so the macros are visible at the point where
    copy_mc_can_batch() would live in the same header.

One thing to be aware of: the test asks whether an arch helper
exists, not whether it carries extra semantics, so an architecture
whose copy_mc_highpage() is a plain raw-copy wrapper would lose the
fast path unnecessarily. Conservative, and fine by me.

The arm64 series still needs a respin on my side. That respin keeps
the arch-specific per-page helpers, so copy_mc_can_batch() returns
false on arm64.

Thanks,
Jiangtian

