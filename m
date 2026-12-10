Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4C88606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Sa191/qk
Received: by kanga.kvack.org (Postfix)
	id F39526B06A9; Wed,  9 Dec 2026 22:25:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE9BD6B06AA; Wed,  9 Dec 2026 22:25:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E27116B06AB; Wed,  9 Dec 2026 22:25:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B4D446B06A9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:25:06 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3096580619
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:05 +0000 (UTC)
X-FDA: 85526632170.22.8F6B189
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by imf09.hostedemail.com (Postfix) with ESMTP id 73FD4140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:25:03 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Sa191/qk";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873103;
	b=Azq/FMXGGlJzbLeXb1FsLFyGn/nHMEmJg5jScZDpfc2uFSwHycght3lRXW/r0B7XM5KApa
	yF13/8cGrQ0RkXt8ZM3Su4+DvaZLVAtXtIz0j5+E8bfDIm5W6OcftIKqEaYsZGpBTvfNI8
	3+HVPpQThf1xbkU2S9Lt454thY3ttpI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
	b=viz1gjenyByDoC6A90XMo+nOhgiHRwVZWEEiuBP6LWr75iaHtMOOSNyjDWyBtvu0xE/syK
	EDIgzpTmhiAUTp7pqoAWrgFCbHF6xOEhqwtIMGsC61TrSDhcNpxOg3hgQdmigAsT3vEG2c
	SnpLxJxCN3LTYRtkHpwij8m/v8KZMME=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="Sa191/qk";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com designates 209.85.216.72 as permitted sender) smtp.mailfrom=3jhsaawoKCI00Ay5BxyA54x55x2v.t532z4BE-331Crt1.58x@flex--jthoughton.bounces.google.com
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso1652561a91.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873102; x=1797477902; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
        b=Sa191/qkRsRcCNWIpo8SRlG48ccGhmK3VhmFVxN9Bkq8dQGEYHxF2GpE2rCYNFbV03
         n4uzyTjaftNOR6dmoyIFMJ8vD20pm/L4wXxCHHswcuMY8br8uXmV/HBEJVxPOKFGRVrK
         vSVZhTfOkH5nGq9Oq+UvKCTA4r0zq9u71v/x+Lha7lIhLZ8zk7jxId5hWxZ3JSEn5qDj
         KpGyv23TvhBlZTrYsFRbAw0VUo/4nmyBpw4WJY8eyx9CoRM6ijP1TN0xZiT0lgggyuiF
         HSBUZQ0gGS0IqpcCqTPEAlzkinjU5RxwsXRB3ORAqmpqPdn0nzrdqHXdMrGpiubutDgm
         rYAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873102; x=1797477902;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBY1XrtCS1KHfvavCXv3jqGDZJ5l3RejET3/Zepibt8=;
        b=XIB432Fs1jFYdfCrJO+lR+CtdHuQ5Rrbpcpa+D7Vg5Y/Q0p34jUDaE8bKOFC1QrA9e
         3JCUaLXQZkOSBo4gT5mczJgYK3YM+Iciy9lWN5R9QKaYP8igyVKUmYHoSDe12uSknUkQ
         L/QvcVmGass2uWAV17SunQKRM6UxxEUS4LEAtnVJrUDee++1EKJn+KFJ88fKYP8X9JaW
         M52mLP8nuQrZ+eGVeIUhOxy4h7YmU8GXz5aHWZQr9TYkiOkThZ783FT9sX+gqTCfURFY
         wc9I6PoI3tTAa+tLhPGT448fubxypLAn6ILu/ntIkLnLv/LQ33IattwEAkFMy8jJ8j2I
         tvNw==
X-Forwarded-Encrypted: i=1; AL+hErFaBPH5T9GnrKKx0cMp2bPW479FtOFyuS0C0D8p1a5Jjl83reU/FuUhcRtoMA0D79TgxhlNc9V8VQ==@kvack.org
X-Gm-Message-State: AB4q+uEk1DiiZRlmy5/1USG/29hzut+hPpUThwwNi/SYEOOR1LimUl2Y
	Mbrj/7bR4GA87ekm02T0heR89mU/c7Jny72sbXgWJK9q3Vu4a9w28lsDjD7yvsFQKciryCo8tdW
	FXxy3QIAKUnqOfO3Q4opT4w==
X-Received: from pjbbt1.prod.google.com ([2002:a17:90a:f001:b0:3b0:994b:db90])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a91:b0:3b0:96b4:ceb7 with SMTP id 98e67ed59e1d1-3b86f0eb867mr5208765a91.8.1796873102058;
 Wed, 09 Dec 2026 19:25:02 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:24 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-17-jthoughton@google.com>
Subject: [RFC PATCH v5 16/18] arm64: Drop BBML3 requirement for HVO
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kyra8gajtug8zkaj89wdnucmz8bgphiy
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 73FD4140003
X-HE-Tag: 1796873103-421333
X-HE-Meta: U2FsdGVkX1+Bdm+e9O+oGBgKd8v0HnE9ugNiRObD0V26rMCP36IKud77iPiEM9ZCYnHgDZL1Y2dYbLi755hFe5J4uRpFM3NZHQm2SWCtJZbTAk13fziX+4f4gtwh12HNIG5iuD3NF57NmXnqf0CdLd09FwyPK8U1i7G2+Jb0RKKfj/PoJ+jaZ+VWLpVgFr75pgg2rh9VqddT6xmN5xLh6CXl9znQkTVyaMd1i9LZ6whZomXKOU14GtWEyZcMiTXZFo8tV8bkaTm4R+HAEm3ObgxDAcgALZYlRZGsc3cswQPUKbUhB9tuoMyBHltx4tK2ubgqxQEAkS/hkHd4PPG+NWTKAmEGLuu1EuBMnr9Qj2xmN9yxOxjpYJXtphBGrdnNhHPL5B0ZEi/fefNa9Xi7GjF/t5F2n2HBD54ERckiBWsxqe8YBXf2/7Hk4HmGkaPKQPOZ0Ry8BaQlzj9l9bm4XtfOEfRqbZ13mIWbFHhcH4eUHlLELILKIHBuhbrCx92IqOq4/oGC/QC8w0xeLpzSowaf27WKXPXFl+r9PqkUppPgFbGOPOW0J70hDJAhnLlIKjmd1GhCjkHGyRt1wiK1/wGKD6suc3DKSrt4D9TYsqnBUO4genLdZavT0Hc8FCkn8pgQGXDHsAV0B3Obtd9eyveX9Po2H7dsmZHAQWxOyY35B2JQ8TC1hM6vBhqU4iiAh2MSiv5Bpg8gvh0aAYNNmNoB/B7y511zZakah/XduWZNB/I/dILswZpiMZ87H7FGL4IrJ84kvNSZ/8sAUIavBdSaMhK2m+9NxRF2AF26acIy+PED9/1h9RxOesBjPJtbfGKDtYlbgZuCsSfV8dOxKXQKhWGWrAM0t9chZ99/JF+xx9QVVc0Z9x5m2GYEv6TjUu8hKrqAy5rjbXp4TgoPmV4CpLp/euU4LJk46L6/4XWT5doCvTln56NhZa+2FILY5T/nRxbJAz7CrUl3ueg
 Ajv55UCa
 fyGN1/WroUD3bg9KIx6jSDNXZUFq9xmYiuMuLZnjSKy0DSSrWAA5LQZ2hu66BYZmxVYiBt2le1kyNi1ZSCWjt7bAIZ6BQ6oUcDi86O694K4pASjCO+PCMgtgO0bq0mb79EILJI5ldIG57BqBXn/IaPjut0Uer6CE92e11puvyx2bc4tXkBg7iHoWAO7HR3/VghupzyspGiAoj+U0yts0/A1VvHsEebx53aDY6xuc/YCGyi00oyq93i9LkMNlqkVo/Nq78pd9sSzk+uilhfb99fQu14ytgapUZ5TIYWZOJFMUn/WT7XTdHR+QPkXu6dIBzc45+ic5gFvIXvGurNlq0iQRj92Fji18yM/9k+5GbciI0vICBfHFkYf0Rw9T2Xmr1gcWPT9gp+dlP5GRkTwvzhpHI1OHLlAetQHjhnSatUQo6Cs3AVO3HQRL9zxGnXxz+xDb3VQ7i/arlWBQwCkfDI1jAI4ftSEDLwQzgu0pMC4XxM8LyfyB8z/+xM68gGii2oee+FqShBS+a0ddUokxFiPNUIORiuCAGF8GU68D6DS+9f1gFxZVhO+SCx/PS/aa8ORKIGwKlQNz3tXv7HF3Z/TQF2bTJY/wkmhJ/0KCE3MBaryIBK79/IZRYHbKEEjIs/NY+McHPopQKL51+iYgY01hO7mvKkLKioJky51CMLFwi2HI4MkSw1eEEajv7lSY8m547jNrhRzM6rMHXlLd3oK6MOyXebTM0RkcE5KDory/USIUFGxUlbn+/XitLQ4iYIg5NZ6q0YGLVBB+vdKUyLnlAPzQXDXptoeTOEXsQKjsv/18=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With PMD updates being done with the Access Flag trick, BBML3 is no
longer needed.

Dropping this requirement vastly widens the pool of systems this
optimization is valid for.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/kernel/cpufeature.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 5259c620c0ac..73b5f0130b38 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2076,12 +2076,10 @@ static bool has_bbm_through_af(const struct arm64_cpu_capabilities *caps, int sc
 	}
 
 	/*
-	 * We need BBML3 to support Block -> Table transitions without taking
-	 * faults, and we need HW AF support to support changing the OA without
-	 * taking faults. Both are properties of the local CPU (BBML3 support
-	 * may only be known from its MIDR), so this is checked on every CPU.
+	 * We need HW AF support to support changing the vmemmap mapping level
+	 * and OA without taking faults. This is checked on every CPU.
 	 */
-	return cpu_supports_bbml3() && has_cpuid_feature(caps, scope);
+	return has_cpuid_feature(caps, scope);
 }
 
 static void cpu_enable_pan(const struct arm64_cpu_capabilities *__unused)
-- 
2.56.1.987.g2ec0ab4260-goog


