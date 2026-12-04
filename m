Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A227F606A33E
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hP/PznFd
Received: by kanga.kvack.org (Postfix)
	id 73EA56B00EF; Thu,  3 Dec 2026 21:18:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EFE86B05B1; Thu,  3 Dec 2026 21:18:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DDD26B05B5; Thu,  3 Dec 2026 21:18:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 20F4C6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:18:10 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E7C8C1A0248
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:08 +0000 (UTC)
X-FDA: 85504690656.25.6D66222
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	by imf15.hostedemail.com (Postfix) with ESMTP id 18199A000B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:18:06 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="hP/PznFd";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.139 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796350687;
	b=h84G2IDou2dqlrPklXiz6hf18ZWmUeFz9COcxtqVb+XDDGh7101W9m0rQuAI1tg0jufeDU
	/7J4JmgTKXrrKHrJ7JSHxJJlI70dYL+0jBH2pIOCXglNHVKIsCNjE4HuAJvicjQ5EpnNEx
	oCQB4jNyeYn5BqQiNY6mZaNs4zv4Zcw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796350687;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
	b=rKWq2WuuhodofjZjYOQ/j5DBwSLZuAvdMKNSQF5+55H59uFy76AcudNnj9rhJKvTkfpWJR
	GAUFmy0hC6OVEbjbTUSKOcd7oQH8dkcHpsaldQAkkYzDdlyY4h7piJN6DjK+lVRbYEMvwo
	eBi9XduZqs7bsDD55qjTQ62RnnQ+GX0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="hP/PznFd";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.139 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-67a3f0c460cso161052d50.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 18:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350686; x=1796955486; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
        b=hP/PznFdon3XpaPpnql7IoHQtfxpRYjZPjwkBn/i+FCpzwfIPnatPtQPN+tg74l2PE
         F20mk6GsINx3g208RRh9B/1Dtuz5q9JgQsAOl2PPXqOBJVqvaUfQYjlxo0+5G9VJIBiT
         rLu8OMmOTyDW8yXQVXMsCBNl0htiICDRnO2oY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350686; x=1796955486;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OnegfADmaTxEbPGE+f039c+8zwMwA7Jql4OQWv9PHos=;
        b=tZ1tkqFkpKcL7D/Dq7AjT3XUKTGQ7d9LXLupCJxCFEcOGY0caNZRnAvv/DuuG0+KRO
         Q9aVa4/s5ofWEbhLHunJvW1hrL421F4i4FF2xbhdXh6mi+w1YUP3c1j+ISktOKglVCVo
         jlZfZzSXbRLhvKNwo+1t0QPpZD1/l6sKw1vFUSYdhG0RytFhl42G/ViJawJLAZRpvPA0
         KFPSv3mJomtHr41hHjdOS/m8d5aw9Ajpqv/OcvJn3eO943l3p/6lBx7qoyYMs/gEYE0K
         hT9lCCC8D+KDVtf2bBrx5eiPHZ75+iiNW2w4qk9estojxJUJe+CLBB2L4Hh9x+75/a+E
         +HYg==
X-Forwarded-Encrypted: i=1; AL+hErEERtbTk/6vy1vxLfF7srEXzOl1INO0pt3EzI2eKE2bBdCj+/HIHd/UnE2MOYbV11dcJ7ksb96mHA==@kvack.org
X-Gm-Message-State: APuU4Z9Wc67OTfspbvw1iYZm9Yi/Plzmg9b+TJCCWRF7DyHSBV0iZMbI
	hnP6mCFrAHOiwgUT/3m8cZFbD9YgAEbw1pH3kGNBNaXvY+v6Q5x9/0Fzzcxjsor1/2E=
X-Gm-Gg: AZFdTZf22lrZdBWQ0iOeVlwH+bUbrHawEZWQw9CH2ivaK7u57bIpcZezTyjNJUCu8LO
	/GdjPTFamRzSiPVtozni77sMQzphIKFUL/EEY0VtzU5dB3YRkBIB72IWVIqJIrTXSIdQ/Ywo2N8
	Ziu4SxD3ICxlz1JLTr/wfwjv6GoCaSeudVyO37lkSV8sO5/965M9hvu9MHP6d4GfM2WtXpi8D4U
	zptd7q7w2ge2q+HP+t5iRy3QAfPsC0VCIaSgRg5UpI1kjFd2/5vkwYdChsFiWDQbm2XpQBbrLXf
	FKP/KQM3V0c1IBagg0xXTUU4YZiGP/lSNpt8dQLoyZzKn701J8hCeXAeeBCP7KczNmBGJ6q+3bP
	E4iB+n1OBLi8NAHUv8Bn7oQ5XEHq8Sh37MCD2IpKNCtzcKiHUevJl1wf7Dh42ZZd8rVomXWh+aV
	YRq54mw2dw6NOD2DFk84CqjVi6KG3Mxuz1/g641hzNHEvph5/C8rJB+gdJdtUaMd0PAdeKVHysy
	txYj0dxbrczEabWp00imIPtmATcNCaw6WybiRRFi/zSRLNoHka+1jv+RVMA2GGjO75MUbhOux7z
	Z9LcGeNmCWEfML0dmudsvPyVvNoh7onlG0ogfo8CwO8u9dYMlLnHthfMPAskyoK/65pn30r/TBW
	3KROwtS4B6oyTCQG8LuD3AyeQKbaZqjDd3BAY5Hb4VaNyapedowlg8b5rYEGrncQ2a9/xQ4kO3E
	ahqIVo/NcQov2ydbjvKbA9fhSuPhM2Tr3loX292RD4fj9aDTdxV856AFreF7CCWJ6Sc5zE8TNim
	kBJT/5726GASicqpfshFc9UA7cNZTpKLLh9qC5oYAEi
X-Received: by 2002:a05:690e:14c8:b0:67d:b870:a324 with SMTP id 956f58d0204a3-67f6a3bd57amr291700d50.7.1796350685808;
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1ba08sm459799d50.14.2026.12.03.18.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:05 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:01 -0800
Message-ID: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/3] mm/util: use FOLL_ANON in get_cmdline() like
	/proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: 9ru7spes5tk5qjs58aq9h3akb7rmm67i
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 18199A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796350686-431855
X-HE-Meta: U2FsdGVkX19Z0ExxP5ewNYWwsGN86aNlgWhIcCwkU71ZVmfWBLskUCeDshvildyELjP65BFFpJFcfLgV00LPFWOwF9XfUucg/Bst/O+7rWWNhZa7EbvG/55tSzkOL8lF10h5CgqrYt753gQl77xRDPBurNGHIUxZxBVQAMPGajrODsidG8t0+iBBmY6V2VYPHKO28u7VMw9m9JGslLsScHbpNI/yxXMc6sX+Cfl6N5KtXFvzKimpXA4/1rjL1xeup09TfwvSua07Tzqcc742R9zf5d2lGo+tL5dgQfx+L5M6J4gG+swtSKruKb4Bcm9Rja4YyBsZiPT4WLbVxEnfyUm9onzAzfAVF7fyUKggHmvkBtaCxMM9KUyHn2iNnKM5SFg+SyKsr62Tc6YfRY5KFjZ31cn9KzaUnPhn4IuqEonCk8E20aspLlCG0mES+P0Y0u5N4lsa8fqgzs/+uNIhjZd1NRkXPU2/DeSCpUet/FsoKNGj51XBTsEfaV48+XIUNvMPIRvNMlA4t6a1z7yF08BWFDu7O6D0IJOJCMIkPSEfhzENsmCU49QkFHYPOQFrjoXgE3EwFq8oyUaoLmBeUAXS0FCh/9G32yjzDyquE9b599itsQZtIqtg8rUq2JIwYxmixEwmYSHMl3Pr8NTHwar2IulbJajqFEZ5PRNBSrMbifv+NYVCVf/GvTMIiMmpwnVUIxb0pr9dAy7+YPaQl8TzRHR4BpbJXBWlhfn00MU+yOi+QGf7dKHzmi5hoxtU3caH5LKQci+0VEHafGWxY0Yduu0htGP3KKbYRurd6nNDS5d+Ru68sVWHuXB96xsksHnLLCCi8CttmC5say5CmsQuk7rVcODKlVx76UTYUM0pj17sNb1ZQzaNWYblIWKvJDg6+etuB5aRg1fO4wuVsjnCBr8qEevsJWU3VoQ9G6/RRmSGaDTRDMP2cUBqahIi4gBCtPkm0bXKuVeHPjj
 DqshgLna
 5+VBb8+ba4UXt3d8mTCZHLkGU2dKNnxX1KdVlzvze9hUhDiWExGWgSoVo/yUFph57lunZ5AGksZ2W1ti3ZtsKeQ2tGvFN+CqK6g72xqvhh6YKWfSsOryxbZDdpbmmTdpO2LgBW9oMTFbbUbUZTF6/Eafp+HDi7jcVPHIxbz9wUXJdnZAo834OeUtNS2Z1g9yiegK3ThxDKuVuGZUdfjquUXK8mYsUFo3q/6U0mTTUrI9qM67ZGKQ5yJKNu27YzikVLJIEHI/GROn7R3d/u4Nq/GR6/QDkEYqaaw4CrCn9fYk4ScRib3hzt+/9RvaKvv1vLZ+5pDiFX1uqfFgQwZvMnmIyhGGQRSDZM6IR+QO6JdEsGpaHgqk2iNxHIVs+E7TRsCDuUy1d282AqIkKKYnSfrvT/+daIpVjZ8mIKkhhu02Ik6vyoTqnga4iHekbFafv3uahr4jf9pR7CxydkpFBeerWLLKxFP0MmzfhBsA9+MHIVHsU6ZSCuq9/sM6SrnTdfr1J6uqN1XkTb/X4XXqIrnOaAP/V0v27vejW0273Q4/L39/TFc2tlEWH3mvkOMVJlsbfPvIvWlLijCh3nXelWmdNqvhP6gt7DC7OHL8Ms9wpb6FHPZErA9bixPHnBmO0XbMGqPLUccDYtoLxijhYBgfUZSHzn/UyRyXU8gcu2dUCDi5jqyKSg8asf97M04WpWHaI9uwm3g5Aq+FpxPTh3iHx3w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() reads a task's arguments for audit's proctitle record,
Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
messages. Unlike /proc/pid/cmdline, which has only read anonymous
memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
from file-backed areas"), it still reads whatever the task has mapped
at arg_start. That includes a file on a FUSE filesystem whose server
can take as long as it likes to answer, and some of those readers are
other tasks, or msm's hang recovery with gpu->lock held.

Patch 1 passes FOLL_ANON, so get_cmdline() reads the same memory as
/proc. This is the one for stable.

Patch 2 drops FOLL_FORCE, which get_cmdline() only has because it was
missed when 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it from /proc.

v2:

- Use a90902531a06 as the Fixes: target of patch 1
- Add patch 3, which makes get_cmdline() share one reader with
  /proc/pid/cmdline (David)

v1: https://lore.kernel.org/r/cover.1795891579.git.chris@chrisdown.name

Chris Down (3):
  mm/util: don't let get_cmdline() stall on file-backed arguments
  mm/util: drop FOLL_FORCE from get_cmdline()
  mm/util: make get_cmdline() and /proc/pid/cmdline share one reader

 fs/proc/base.c     | 134 ++--------------------------------
 include/linux/mm.h |   3 +
 mm/util.c          | 175 +++++++++++++++++++++++++++++++++++----------
 3 files changed, 147 insertions(+), 165 deletions(-)


base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
-- 
2.56.1


