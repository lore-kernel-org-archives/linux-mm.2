Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4986460A2606
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 09:59:42 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 4D6DA6B05B0; Wed, 30 Dec 2026 04:59:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 461476B05B1; Wed, 30 Dec 2026 04:59:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 327BB6B05B2; Wed, 30 Dec 2026 04:59:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0EF046B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:59:41 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7F990160A83
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:59:40 +0000 (UTC)
X-FDA: 85600202520.09.BD164A6
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf29.hostedemail.com (Postfix) with ESMTP id B35CD120004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 09:59:38 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798624778;
	b=m7fV+5DKvZDbIlqWl+dOeIz2H06kh0FSic53MbMK7KZWFl8H6MOmiZt62GY/VmwMhxhJOn
	OD8ThzV54Zj2hAipRGBieh/URKMv2Z4L+7dbUHIIY2Po6t50wdVSvZAJ+dJwGMWT2z2C8i
	usdKL/x+qJn2NFEhZN0DnZYktN4a9YY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798624778;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lwx62ARdA9oH3DcgX0h6GtAkRDexpfTZDL2nO13v+GI=;
	b=3RFewaf2XS29jQyx3n2gKtVFn4t6IlSU2DBQon93q5QQqFUlzu6q8CPl6ShWsNm3Re5Xt+
	1TQOecE5vbmo1jQCa+etDuIRBEZxjefEXVbk7x4A+UolWMsiVKzMrEoQArpqn8jyzp22yb
	PxTl/SSZVQnVoh50VQJS20kvH7UhFQc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of mstsxfx@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=mstsxfx@gmail.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=kernel.org (policy=quarantine)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso49692645e9.0
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 01:59:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624777; x=1799229577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lwx62ARdA9oH3DcgX0h6GtAkRDexpfTZDL2nO13v+GI=;
        b=Cy9ZcGPeWzW8pJFRxNgLQTlIfKuVBtJ4mN3+u0Xz+XOJREIDwxv07kwcvW0FYLOYdB
         H2Esyxb98C22hwOzDkJ3G90plzl7ym6qxY+646NTWBwD+vkZq+zRdagpNq3gh99IVNaQ
         eHYyHpjjLkAfaLjDOxRT8XrdzEeUJbsNFIOD/yL5eOm9xcL609sRGNGdKNt9KQlxcnZJ
         O11wx975jVJDe2lrAPqfZSYru/6a1Ql8yOtM0X3V6quy3TYvdUCSjRXjcSsCBCtheri5
         nIaUYytP3HAB6//w6BCKIrUxU8JDrJPB3CAnZyQYXYGeQOdZsk63PZtapdgBIi0oqEn2
         +46g==
X-Gm-Message-State: AB4q+uFvhmweM/G9WtLs53YZTro/5gnqI9X0Doxh1WOTg7SIeSYbBxVd
	24QuvUombSdW05PuG2E3mTrg012dS0nPbd8Ulvh4xdEhWZbw3zg4WwkSLoOhEw==
X-Gm-Gg: AZFdTZeqLAeXX3juTiFblq5+VrpB4zVqoH0I7xVuFzb/itIxwsxEiuUwMykBJ0UBYG7
	9o99l6dM9yTnY6PoZ0Gvrot3FXu6L471rvP5/W8Ocr7xyvWWv1AQvlKzY76f3iz6riMurQYYuWa
	kP0vOQjdEObI3W55nwG9VNae3ioWnIpj3WgI0y9ibANRRxFQgl9BXmZTrfBO+a7Lb9ETbYaECx8
	NGk8lVxjny2hNb/zZUIOpW8G2EWwMLY+FlfTcrma1cTukoY1y1aZsYPqRsn0c7G582QVHqDb1Vl
	iaAlCLdsmC446Io7zU+oKyuDtxMFh+hQnMmuvWXEdSJXlj/Q/bA19kikGHE03R0kmDknSA5V/3E
	dibdqPG1oQx3+e9n5dkCKoaDr/rl1hRQuNUf4cRklB90LR8QWiAF3oLksQP4dI2E7ASQ/SGlrug
	VUsyE6ftFRrmPWYu6bA3N8faL8PJ80pp/kkg+dl64vNqfjTbKsDpkHuICKhDIps8OaWH6RBEPPY
	suTlo4P8QkjunVi/mK3oYwlvbQGxrlSkmcpKkq/AyxjNQ7kiaGx/XZSkt9hvNll6i/MwaY5+P3o
	A82v1nCgz5cbZiwuzV+5HQKHqw2CimYQwQ+vlK7D5YqUG2S1hOGeSHulGi95Oiv6
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr397622335e9.26.1798624777263;
        Wed, 30 Dec 2026 01:59:37 -0800 (PST)
Received: from tiehlicka (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm502784865e9.4.2026.12.30.01.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:59:36 -0800 (PST)
From: Michal Hocko <mhocko@kernel.org>
To: <linux-mm@kvack.org>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <guroan@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	regressions@lists.linux.dev,
	LKML <linux-kernel@vger.kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 1/3] memcg: make MEMCG_CHARGE_BATCH page size aware
Date: Wed, 30 Dec 2026 10:59:25 +0100
Message-ID: <20261230095927.237372-1-mhocko@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228175443.1531068-1-rkolchmeyer@google.com>
References: <20261228175443.1531068-1-rkolchmeyer@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: B35CD120004
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspam-User:
X-Stat-Signature: ryq58tufuf57omw5ycmwspo8gy5647ig
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam: Yes
X-HE-Tag: 1798624778-284949
X-HE-Meta: U2FsdGVkX18yEeUbBXagvOR1mmmMb5fJlQPN5UBCjJRX9+dbVqTLZT9+EpezX9QyawbzZDegScWdAjFaOVopKxvjADwxOZ5nMFJLAaWOBRW57LjqmRjeeq+pLTnTLTzkUhbCnm0GtJHxjWbjBxOms9S7XUA74H9Jd2hyViWrCl5TuNXyZs9cbfxgsqqXQWZndE/I5VeSTAMIENUNfz1lMAU8BICEa5Nd7mMM2Kxnq0SgXlf2Wk4ulNeIcrQzmDcL06n2M4bz0JqUORJ431ACqVFwzsKeemB/18n8v7rwXQaa9r7haxiBBJ0OJzO65kYRuvmtrQdrv9DZ+60xd0acRZTfWNvsaMy5T925al8Iy52YhWIJ+Dg7dDOrzo53ifYMjuOV++g9nDEB0IHZz151C0mpCH7mmcPyoSMhR+qsf98HpgShBPeHTNO3nqVerY8HfNCSAi9mOFKCTsLw72cv8vC3JSiDK3JwjcM75M29Ky9p4shWYTdEUaSN9+pleTiQWR4dKw0wNXHPFvTKZhWZdw9SPA1FHVW+rTGVKo+HtQRox1isagnyLPhmytKljR63YvX2YPrtGVw18xHXe+W+efwyyB9ZpD4p9Q9AP8PZ/sfBv7JGIYGXF0QNeCeH4z+mM7CnBlWrdGTyMjlRC+ShH+MjNVmX4pjeByn6xR97KkOwdhXI75fnnWFKWAZYrRM9qrXA5ZmG+gZV24jfth1FCTSRz/w45Xj4zf8AWSwC5l0ExKADJ1Du8RKGoCTVd4SqyAjyaWANefTkPqRmibzC4F/9D+tuaYnms4Gmq7CKkQiarapDKFFq4svV9Jl8mUogJx5jaAPz6hJ6Iku6QQUvsrLTVDZewaD5nRD9BEKcbMFYKJXk98mQ2B6kTNmyAhk6gpHT2kg531NWyT8vtYSfzuYs+L32NVHYwL1oe2FLOXY2cS7xckbH4gCRYdSJCeRVqOQxbS5gDE2Dk7DNTUf
 5jHJ8Sdz
 9A1nNZPC5eommp4se00iZjoxB+xYjA0nA8Z1JPynXCS9Q6f+GQ4JYqqCLjYnaboZPATrCqZwrlSnGAdicbi5lTjtKV2xBzdrI9FoKOHSCsVokxitq0ptNv83aWYjJoCylPgpqSD3l+9mQGUuUP5TnGdeJJsm4Vz9MtCq33OvN3VchC+lg12cJO51gpzt88m4AoLEtX4tommgDuUl90DhIkQgoLH1MC332C3YLKbYmP3xim3sMmff0es44aNb2px6j4osLjdRE/gc7a47n/yQfFCdaEEqlZoOgrVD8OoOnxu5vIQYwdq41qm0u/ab6ge37geXe35P2WMnP8NyR6x1xsC5/iHznodwbWfrt3FCNjFDd3YF2+UIQsscLo1CLlCmFTqw/Qp5Yk6lVxYGXwdvtwChmZi5ZFuEFsyOcQt0e1acZkQzLapMmUiSA+gKiCUy1g3CGf61Epl/6Ofn1mupNskJW4s1aE4bJy53XG3WTY2Ko9MOT3d409/5qWqbkpuWGQs3TFwh5ICGMi20c7V015j9PKuZiyGczdv2lQS2sUuhJH79ygG+cLsp/2uArdWD0H8KEFDZI5km4T49PMsiM+bfkUPN/lQEfhqFkR44C8439TlI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Hocko <mhocko@suse.com>

Robert has noticed that their arm64 systems with many cpus cache
excessively and this is especially noticeable with smaller memcgs. This
causes a bigger discrepancies between memory.current and memory.stat as
well as cause early OOMs.

There is no specific reason to cache 64 pages. This turned out to work
quite well on typical 4kB page size systems. With 64kB pages this is 4MB
which is a lot even for systems with moderate number of CPUs.

Fix this by making MEMCG_CHARGE_BATCH page size aware and keep the
current 256kB size so there is no difference on 4kB page size systems.
Long term we likely want to make this more dynamic.

Cc: stable
Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
Signed-off-by: Michal Hocko <mhocko@suse.com>
---
 include/linux/memcontrol.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index 932f24f38c86..82c971e5cabd 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -360,7 +360,7 @@ struct mem_cgroup {
  * TODO: maybe necessary to use big numbers in big irons or dynamic based of the
  * workload.
  */
-#define MEMCG_CHARGE_BATCH 64U
+#define MEMCG_CHARGE_BATCH (SZ_256K >> PAGE_SHIFT)
 
 extern struct mem_cgroup *root_mem_cgroup;
 
-- 
2.98.0


