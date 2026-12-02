Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88B43606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2E8oVfL
Received: by kanga.kvack.org (Postfix)
	id B36786B063A; Wed,  2 Dec 2026 04:13:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC01C6B063B; Wed,  2 Dec 2026 04:13:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9AE4E6B063C; Wed,  2 Dec 2026 04:13:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 733886B063A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:13:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 04945C024F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:23 +0000 (UTC)
X-FDA: 85498479528.29.7C12988
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2C81DC000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:22 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v2E8oVfL;
	spf=pass (imf22.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202802;
	b=mQdz0d3dcUMGico3eZNsvWLxSzSbRIt0EBGuqOGKL75BBZflCME5aky/x7I6Z84Vw/sGT9
	P9oOFk9oB008QqSJqwD50sRyBX1KhneAgn1AeCZUld6dIwffodXe6UTa8byEhVMTtcCxZO
	5BeujEjk2BNcFnWCkg3YlLDgPZx6edY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202802;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
	b=WBgdQ/SoNd7yT7SfhqqCXpWgm9j+fEvVhdjqCNPQvzoWzURO4e6tdjRYbHg+xN/j6Y9Di+
	xN7mWy78ctfyFQvd5bGY3vbOf72qHmh3Gyx/RzTqCZ6tUEl9ZUOepFflM3gMUPgqB2ynQ2
	wuR90QChbx9zH5tT1415oVeZ3T2qAX0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=v2E8oVfL;
	spf=pass (imf22.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cded697ba49so2376151a12.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796202801; x=1796807601; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=v2E8oVfLkgZnOfdxQZ04Rs5FaryXkrebfnS+17EOmPHsnIcdFMkOv6dtiPFxT+3q5f
         V6Ytv2aYZvp7QiB7tskHwVrsVKj0KQkPs4Sag7NR29KV8VKvs88M0pGX8afapZZXdQuM
         rLdENEkvFtB15GFeD0z4AhgPN5wrykXiSjIzgTQwBT6yTprSu+8qLACAVirxUjCIXtvf
         pzHSqhs8p/pOEqjeQlfnXhZVe21GV5JE6hxWbf7wpyfzTJ3spUkrmh71IwgmR5sLL4OJ
         EwqIwiDv17rKbOvNiOOK5uEqmJqCyxhKdBjfNbBxKETh2xCvuaHk7XvR0x2wfkpxCun9
         vKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202801; x=1796807601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AM9anHABUyjW01W2EkvUFMeeU47wKCwrYw4qy5GYPM=;
        b=O0x3kqz+d3UTAceX/U2SfhvfKJigpnX2C2XWOYoOgMRcQ0XGQHGMq8Am/1afsW7XuW
         5GiU9avtXMlBbP8H0IzksFPyW9ivNI6OR2fD5gdhjSf8Ks9Z9eweD4Z1NL1JfZ5uuyVn
         rjF9OIbqqfat7QmvqlLccrEftJuQS0JuScPXe0QuXn4wCsvjAmNNGTpm88e1ggFx1K0J
         aVO4z3AfjQ2QKDTf+DIfdrP3hXhjLN1JKw1NJk1zkyJsQULcgDbFIatq6L4y66Krzz4I
         DyFBsuG7zUJ02/ju5DgkT/Jvc/fVodJGl+v1UPNOKwMyE8vQrk5hnPzQJifMzV38sJEQ
         I3Kg==
X-Forwarded-Encrypted: i=1; AL+hErGRQni8GyILEA2UcLVeF1b8oKKLJUwLZAWx7at83ztqoQc9JXKAe2JJgq7DVkSJiOybqu5V+TLJ4A==@kvack.org
X-Gm-Message-State: APuU4Z+gOfUeGb9FlldsIzY8l1mgz3JAhfiOjMql9Uc5aMHQAFGjb0BO
	BxktTJLw4hmFpDnrZCyrBq1r5kX5MBvmYpvztfPuRU5r3D0IoOEe1Lxt
X-Gm-Gg: AZFdTZepw39qtHwsNJsUZviSDgHOoeoYlBmkFrl20dTyWC2gXsIiJFnQFcA7vYDJocJ
	BFeh6byF/Vu/zadOyS9VYXWz9cjE6Y4W2+mFK3q1aj4pGD/vKRAlhOX0Ab6dspZeUYHALpFn/fx
	dHK8Z/VxTvczQ4/9EeJ8WBKNsldYf71fHa5PvqIj8qXzkJFiA6nGZRqp9IRZYmCCzu8VMa6rskC
	HU4QiVnc4+0aEA5qkXQ091XQ6OD/EmcyVLBDdzknlb472XG2LlP6oN2j2gAFA9uRPfEQzkT5uPX
	tP1h2qzIqWTP7ZaTn18UT+9Ujkya7nd8aOrxAdm9NuXdr8E5yCGVwTTsqFXejqmeysPBUPBalAd
	RTrnziH8TCSGFvUdO9ZQfR4As6ab1PpIHw5hxb1BejrssV1uB9eNDf0czziMI0pEZDtzS1wY1R9
	uLXgxxcUsUGfEqkMS+gKqe8oOao2jCEVhIdUDQsGJy8gKe/U1ebprATTrDI2exkm+rsAnj8fg5K
	Ptewf1wJUG0+zFB/CT8IJ0o95ZFPsuS5liO/ave/koYnnxit5Lynt2tRqw6sXU3OKmbdRzPJidO
	9lWQlkXhktmc6UMa30k9Nx9dwjCUg1zWTXS6o9fLfjz/BEtuKMdqKUSCag==
X-Received: by 2002:a17:90a:e7d0:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b41c95fa25mr39527699a91.53.1796202801044;
        Wed, 02 Dec 2026 01:13:21 -0800 (PST)
Received: from mi-OptiPlex-7060.mioffice.cn ([43.224.245.234])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41adcafe0sm65347467a91.16.2026.12.02.01.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:13:20 -0800 (PST)
From: Wen Jiang <jiangwenxiaomi@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mm@kvack.org
Cc: Barry Song <baohua@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Leo Yan <leo.yan@arm.com>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wen Jiang <jiangwen6@xiaomi.com>
Subject: [RFC PATCH 4/4] mm/vmalloc: page align huge vmalloc sizes
Date: Wed,  2 Dec 2026 17:12:12 +0800
Message-Id: <20261202091212.363755-5-jiangwenxiaomi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
References: <20261202091212.363755-1-jiangwenxiaomi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2C81DC000B
X-Stat-Signature: y7rzt33381d14fc176c77ag3rxkggpz9
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796202802-322074
X-HE-Meta: U2FsdGVkX1/ATp77cXRFDb0VFpnLskZG5UBGdRhcQb2gyK/p58EaBQgV8C3evWWW5wnVVwHvvP3pp7k66r/Rv0LceFHrPwGhA8v2lMcT/yd+zEIw0LZ9aYeF+nIGk4MaRQEX44v+pzD4QXdczQntFNJrb9pN9suc+moCB+QvddmD54IhD/xgrf+gf8FNbXCl1HbnscnwX93JUKHEcf+sSFPl+m67bmciQLIX1SgxYf/3Gk2HmcBv8FP4c8ZdaUQMw9RUs1G4HeGjm82f4zNXtjlLAaN0K90OFzG7PbOObARca8h4R8rIU9LAB3GZIYjANCnbLcKETm6S0ZudRp/a5q9R+u8X3+1eYiKt9N2H6ptRG8Mr//bKdu8WxaAaDHGGsv4HNRUa2HUOFU9Duvr5ktYHDOB/7iPtcoPzuwMkLReH+6kSDSo7ZrbimObQjEH3zYdSLGLjHPTjce9mbrmlaqUy19+yo47wFJ90ia/kY/UGOAdB8K6o8vmugmc5WI95pJ5lv8/MbkT5hmnORw8w6zL7/fxwBp5BkuzNFOWQh31w1Dcs91znFK/ggeupfOUBFegLyYELz4dUTSM9JXn924M/PY5IP5V552L5NJf3xowOPGtmHDjJzv3pYDbwvcKfMhiZM4AGoZ1aBiIrV5pBdVai5OGYjV7+RpT/pc33XVk7NIsSREy1kt6+XcQ7fkS6i3O44QWcQuO6XyqEi3mUs44ku7wpFGFZP/GTAjUFGpiiDO8l0Ric0iJbZ+/87eWrtwqL3ZQY6geT+bulY1ShRo7aLwqDVaVqrQ+mVpP+nh2O8wV52xCmMVcWLDsQ+zPKdg0xZBfso/1Kp1YflteCwPC0klI5NuQPm7qNsd8cz5cb683l6QNqN+sQPp51kfXpDtMsU3Yvu6R4DskJ92en7QxR7TUuCuwYLEVxdUEISbW6ZdHdWCFRpcHhd4LyaantxRvAya8nno4tOC3yrjQ
 +Q2xQXPP
 CMDd2sc5b8jnBr8WjofWCLOnZnqDYpfO+U5W/14UJSOgUhMY9YdPUWBZvFEWX3UIofdi89BzOcaOeDIja5a9I9+OLDNx+KjOg4OkVAqWek22Vv8r5NZx6MFWsA4OQKR+gWY8zwmZaZt4OmRLx+b7DaaO5NHKRyu7XjB68urTzPUWWp2htFPUT+FtqKVy5ehvMW1yv/+e9Ezmkx42I57mpYbKKR3xQnZ2iVddlLBWN58xN6Y9rNmGgx/tlmW2bS5C8ySGF24dWpBfkYj+8fzTChGfeWws1kbv2cUaXwvZcD5BD+ZzXricx4bs2v2OjNM4n7jLW7o70RLU7pITJldoeqIi2OSa6VPHAIn9GT4aJP0gcHVmxjc7RfjdifXDqIe/sNNTTwp/VhszssMbZi6ueGN21SJ3ZknNId5e2kocUDUGwQv7fp8j/AN0x+o4IMuRsxrsyuUQckBl/Wp8jELmQTi5h5DRNCGDXLkIU51x8tP4v10vMeZ3t6Sbzk6kHa75hTMFg1pDZf/NtY+NDrwomoMcjb3Y0Xme7q1O8Du477wv/12EHMu5Tkq82Y555AOGDjFKx6sdsQQDFfxZCoCMsJ/xYI7elnumiOhKEm0T83Bl/c4DhvH9tzWEfqdnvH+HzSStkQMrBlvG0sOnobr+XoW+hF6c58QVmI2o8YiqPp91zYdyUitVbJwufXD1pZkYnEQvrnbi9f43Gs2tr2wvQ0cLbBbXxlDkRqosk5WWeIXanVT8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wen Jiang <jiangwen6@xiaomi.com>

__get_vm_area_node() rounds the size of a huge vmalloc area up to its
mapping size, e.g. a 2.1MB kvmalloc() on arm64 reserves and backs 4MB,
wasting almost 2MB of memory. The rounding was needed because each
huge page allocation filled a whole block, so the page count had to be
a multiple of the block size.

Now that the allocation falls back level by level and each level only
asks for whole blocks that fit the remainder, the tail of an area can
be backed by smaller blocks or base pages. Round the size up to
PAGE_SIZE only. The alignment of the area is unchanged, as it is
passed separately.

Keep the rounding for VM_REQUIRE_HUGE_VMAP, which must be backed by
huge pages entirely.

Suggested-by: Barry Song <baohua@kernel.org>
Assisted-by: LLM
Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
---
 mm/vmalloc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 5edc6bd20969b..f5d9f61892b2a 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -3313,7 +3313,10 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
 	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
 		return NULL;
 
-	size = ALIGN(size, 1ul << shift);
+	if (flags & VM_REQUIRE_HUGE_VMAP)
+		size = ALIGN(size, 1ul << shift);
+	else
+		size = PAGE_ALIGN(size);
 	if (unlikely(!size))
 		return NULL;
 
-- 
2.34.1


