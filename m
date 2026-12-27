Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65D7C606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 19:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=lMvk+Wq8
Received: by kanga.kvack.org (Postfix)
	id 4F71E6B05B2; Sun, 27 Dec 2026 14:05:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A8766B05B3; Sun, 27 Dec 2026 14:05:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3971B6B05B4; Sun, 27 Dec 2026 14:05:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B38146B05B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 14:05:46 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A9F0C40510
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:05:44 +0000 (UTC)
X-FDA: 85590692208.21.ADAEAC6
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	by imf13.hostedemail.com (Postfix) with ESMTP id BB7352000E
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 19:05:42 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=lMvk+Wq8;
	spf=pass (imf13.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.173 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798398342;
	b=qfvbHeaGxZQmJZRWo5Rp6obPZGlSPG2SxUhiXsZN3yCuj8FzvyHPvCp3YHAypuV7296TFl
	9suwrfVfuQVEizBH85tU8lUiZzYbv4u3iqZ1tEqA39fO3IjEyfP+/AttVGnc5XNvNvBgaa
	IUD4bgzrHxL/VkYSBUdIU2TZyV9DZhM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798398342;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fCiq5z2nrj7nt4M9It/aT6eOSBGaabCZzBx4g31jmmc=;
	b=3L00byi1jx8oVo83tVsnpr2VLsolutFl0NmXuJkSHliOni236W002uDCD8a/M6QVU7d3mw
	QezmKc4hI0bTIC3x79otts2TQk1XLix+Qv+Q7Q/2Lr51Jfgca67eA6XLz98h7wKw7yUM+V
	3zhxQYr5yb7z0ZzXa5wNldHlyzYbI+A=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=lMvk+Wq8;
	spf=pass (imf13.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.173 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952643d2dffso653309885a.3
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1798398342; x=1799003142; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fCiq5z2nrj7nt4M9It/aT6eOSBGaabCZzBx4g31jmmc=;
        b=lMvk+Wq8FYwK5e9BICsau7LK4w0bH4Zv5ITe2rX4/YWYewnyDsoB3kGQZi9RX+HoDs
         CMS8NL70J/9N3t4QGXgVNtjo2u/dlFOjqgoSwvQ6liCkeBnBhrE3ZkwvOnjBqEcxtvLP
         NLm/k1m9HmpqHwsh6aaFYZ88wirPUd0175iTfZZu3pd230WpnQbcCE3PUaXHstC5chX6
         Ft4tCSuseAdwyhabran/gJdARYC5jMi0O22D7GDydJBRrwgCLX0RF7iOjVEJfJitI4Gd
         V77q3KNsLpCMfSpZPC4RLKCXaC3PzXWbUcvJ9B6AiyXZg8iqm4kuJThu/m25hcmvT9+Z
         5vGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398342; x=1799003142;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCiq5z2nrj7nt4M9It/aT6eOSBGaabCZzBx4g31jmmc=;
        b=L0GSP77tGvCa+HzuCx2LpR2fuXpK7R9mWwalM6bYdLm3YVF5Xgf9XqBfIevV4/JqBG
         GMaVg1m40dLNQvd2bZz65rzTFfwRFrUtvFS2KSaafLTP/Bl0bMlobWxdSnPGuRlVwhtv
         tPlFxSfjm96kiSDF8aS2Tn1YyHt37luVkYc632pBfBm7KFXNYXk3mJxiT9zqq6FZlexC
         7UWY8MWDb1/VJ+j+DOs3lILSmH4fMtUGtdwm2PmF1u76u4p5dRGL6z9l24wwruL/d0W+
         DuAtjFuguBeZtf4sLVVWgkksREqllMKbYfCwpHFhvkPR3jxDh0r1+5qkjZwG1oojA+ZA
         M0ow==
X-Forwarded-Encrypted: i=1; AL+hErEJNEziwFSb1UOQc576iZxEWDt9bex7oAeS0KK7i/occUJeiRzj7O61IvKastoUFbxq1inRIqcVZQ==@kvack.org
X-Gm-Message-State: AB4q+uEtFzbfqMTUhOA09eCwxaIJkPqOwjJZKGNbLysvG1LVM67S3OKl
	IQQuGHOvrWFpORMrxAuCRRNwVnZqU+IYxgxpUdD7yHtI6FS3LgQz6zhvNN9bLnW5k3E=
X-Gm-Gg: AZFdTZfaPeOEkg8s2uXZmeYFnktcKudjyuzdWbK4kMUKZJ7nAqhaGgkA53at7tyCasp
	u6GnjMTz4+YfZNXam+nAn/FMEJgzcgiqsO9A0I4ywv7YDy9fbYt1Kv5zYcZrIAcWw2UFf5LYbTx
	P/7HRsoaTytlVaG7Uo201Mr5xxksB5EIiDfAKLf3YZm1kkBPPnlqsjqlG8LtB1UUSio+MjruX1x
	v4NDRnUXZWnjioXZeD0fPNTQkpsEV2gD7U1gIHA/DYM6NECsj5fIZGU7O1De7nmi2XF4SyQFxjv
	ADiwCQ4H7usPaQH3D4Hv4C7n1o36JPCZGezI2fWWRldnzYn054bFoaiRiYIGbJmru4UNtl/kJb4
	W23+EDMsHRLewprXMkDrrDg1kLisdHjL0OtHqQmjWRbd8hIdWou1Vp0yVwNue+cstjJdwrymudL
	dhYdYhnxauZAyb4EueV+kuNrWy0TXVjinc3yk/EEHiKaaVi1mNIwdH5zILXD1srh342K0RBcDkI
	igsaiTouMQHd1fEiWsZFRiCwk2zeqeeXvdrVMVlQ+rogzgxJKhcV0u+Z28CjRjcwrakSitpDFE2
	eRQQ/+TwlVJ64TXL20UJ6E+IIt65sZxgV5aD8vb710gv7X8m2GigKwdwLLvYPGEvvIWb6cIHplW
	Sw1/WTBbwWx4cRCFjEEnLgGCr3Cs=
X-Received: by 2002:a05:620a:2986:b0:953:de73:456e with SMTP id af79cd13be357-9562b554942mr3497340685a.13.1798398341751;
        Sun, 27 Dec 2026 11:05:41 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm1778779585a.38.2026.12.27.11.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:05:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 7/9] sched/numa: scan PID-inactive VMAs for
 promotion in combined mode
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: sashiko-reviews@lists.linux.dev
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>, 
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <sashiko-outbox-278739@kernel.org>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
 <sashiko-outbox-278739@kernel.org>
Date: Sun, 27 Dec 2026 14:05:40 -0500
Message-Id: <179839834013.3888756.16957802833195234277.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BB7352000E
X-Rspam-User:
X-Stat-Signature: xa66t9o4mw8r6dcaicf43qizkiq5hdsg
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798398342-493848
X-HE-Meta: U2FsdGVkX1+BN3f0T2CzzhH5ZIpNWCdm3mkshGTnd58RDIj/TMP/1T/FjSeHC6exq87xuhZeMPdpcCuR35cG5Q/BI+yDDxsMBvrNGlQGg3cfIWwdEVwJFC0dw6YQi2HnyGrKoA4sueJc0o4qAH3rEmiUkYQFFkdvnJ01WJKBq0jBvPIkPYkYUjP4KBVtrPq4geGwpEl4D6LIdhvrcpONCtjK9p8jwVFFo+gHccV9hqSjUbkweir2+dUlrCWX0dZDRLMQqkmDUbj9E3KpY9kCLbgT7ToUstNuD6HilwBH0+O+SuePhVQ4VDkxNBR64+FFn69j4mLZl2nFuEe6lfV6teowwqxchb6Id/WLVFgrGuGou4cCicr6qa++SkP7MWROmyvyMeKbsRp5j7KLlqpescOfKGhYw/YQtP5+WL2DpoktuolwtJ8lu9wvE1UBfCZvnS2mD1YPY4BwQYcSWcXAHQ4A5+mUd6VKCjf1lH2fMysksqJKOJpiZjj0lpzzgaAbg3XkS8NwKZhTluCI+68/BxUuS79IbvVMaV1RDbAViWL/eH0hdpiLc2Ah3cksNXnR0N1T6I1SEGQiZHS8F8Z9yQ+oxjVbFNCyg3135H3bfW/8lERVgXijkUS2s2Qs2eDs7R93Qrt0b3oKIYlbsfvOGojtm0tY/8x2VEueLnk/0K/CzY3vdCoJgvRO86cnhGeADVP2koPAXKvnK/ETkPUWSXCrGQzKjkcW+VJMZ9ZfDUJegKcWTHA5BbNPTn9s+fPxvK8jbjRAiyQrbOu4VzoYB3z5IsZsr3ZHU31hgXTAdPoDLgd5rmaLIm73lWQb+lBPpPtfvwmUEymO7LiRB3fg64F/QMJ5Ujppb5XGYnAsXQUFbBr0Yy1RX2u+YQJHuUcCuSf/FvmNfLrY2N4jjK6bDBODx5sHMMWm8lv6ABF3cHvXbjOlk0b008k/js3n+HQ5yDCh4ZYTby4wdaQ3Kc/
 bCavTIYH
 SA6qxbkPAA4LChOpZx+nwOrRq2oRA4OPNtbfaULzD89tXNbnz2Vsz81m3zql3Mat1nYULl2vxEuUYpoIekZhsRTpTrnX95hTZuJPN7LxComErkacyl7hC1vflBSPNtNeTkfNjVMBzsa/21LvtUcuURXK9ufL7kcBJvSWocSGIWpPohQXgdQEZTj3ZS+D7ujUPxu6mDah11l67j77EyB9QEuXLrV+3iyVWAMLMGecUnR2SxRHTKT+SYAXx5RYscbW/MtQtN107ebMpsdHeYy2WrbGn/0uJLT2gDLFHzSpwHbDQQKeYxgRcZxn73GVDciPpm0WdMkGpkIBbDpUyO+dDbR/vfxV5oMydJEpeHxSvozo7C5UdiybanPARZ8OjMr12LDZTBVNDOpVkyNpWjP9+Cfp9xtFjRT/NBzFzaw2keDR0v2M7a9nIQZ02FjWaldFV+4N5pzcHeb4J20uOSy8ZNia/+BtxkWbXHC4g4u4GQDY0hdOD+Mqe6nZi15PfGvvpkBJ5e1AJ42kyGMU1ngjMRU58zQxd+RggCTdB36YYEbcJjIoxyR4Y8Y9TP6/2gZ13TJB7is64lE3T8ksrkd+Tq13Jcw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 22:31 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issues to consider:
> - [Medium] sched/numa: deferred promo scans advance scan offset past
>   retry_pids
> - [Medium] sched/numa: resumed deferred scan skips retry_pids or scans
>   only tail
> - [Medium] sched/numa: read-only file VMAs spuriously set
>   vma_pids_skipped
> - [Medium] sched/numa: combined-mode promo scans walk and zap inactive
>   top-tier VMAs
> - [Low] sched/numa: overlapping scan race on promo_only in
>   task_numa_work()
> - [Low] sched/numa: unmarked prev_promo_scan_seq and numa_scan_seq
>   accesses

After some extensive review and testing, I am going to break the
combined mode fix into a separate series because it's going to
require some general refactoring to make the code reviewable.

I also now have really solid reproducers for almost all of these
issues, which i'll post as a separate series of selftests after
some massaging.   In the meantime, patches 1-6 should be solid.

(posting in the new year, happy holidays)

-- 
Gregory Price (Meta) <gourry@gourry.net>

