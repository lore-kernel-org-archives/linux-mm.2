Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A5C4606A339
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 15:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ri3Lc8ZG
Received: by kanga.kvack.org (Postfix)
	id 950EF6B05B7; Thu, 17 Dec 2026 10:58:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 928EC6B05B8; Thu, 17 Dec 2026 10:58:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8655B6B05B9; Thu, 17 Dec 2026 10:58:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5AA806B05B7
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:58:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 89BC3120345
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:18 +0000 (UTC)
X-FDA: 85553931876.02.341C24C
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by imf17.hostedemail.com (Postfix) with ESMTP id D60A840017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:58:16 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ri3Lc8ZG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3hwYkawYKCIQ02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3hwYkawYKCIQ02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797523096;
	b=YVgaxLYATUAo12GE7r6r4vsSc1UTm8r2VQODC6tFcQvLlVvtHiYH5vit2cTt6DAmMWp4HD
	pOwQdLVpgDjg3Pwzl/FQfJyHahlX4M8LE4qfdUJjjG7IyPvBg3iM/DLt4xxyJP8HPbOI4L
	t3GAnZF8ibkpGBxfr9iUr4XzS0GitH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
	b=3AMDNZIopsJ6h4vJeoX+DIDf9s7mLbQ9npykYi7T+5qK4u5GC8fkcjm3ZAJ0EAiuvYMcwE
	HxFoxusVlZOxGgmxCi+gqnN271VyBx+IgfuLqvoRCRwNhVoUYxAlk79THvtGdTc5DryuEI
	zQbBhYpeZjkPXM5i5T8A6Q/nWRJxRSw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Ri3Lc8ZG;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf17.hostedemail.com: domain of 3hwYkawYKCIQ02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com designates 74.125.82.200 as permitted sender) smtp.mailfrom=3hwYkawYKCIQ02zmvjowwotm.kwutqv25-uus3iks.wzo@flex--surenb.bounces.google.com
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso1145712eec.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523096; x=1798127896; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=Ri3Lc8ZGTzj378xwYGv1GAtkQkJkaDC+J0hIMJDThCsW97vEynWrPvzkJiCIVjTFBe
         gp6zen4QxkAwEKSCxz9lKkg9w6wAOxt89T1Fx/Zk95J/D8tIgqIQpPnCra51LCWuWi5V
         YbpvNN6yBNkFDLIsQrCH3fq9fraQKjU4Qd5FTgrXBw0m+Q9xOi2koN8472nv1RjelFfE
         RdH6jGVP+O9CuePnGzWbC3WejxDU1RAT80D9oM3r8i/6+8lL+AKezatfPyzYl1MEpk07
         NUR1yFg892Xc37dVwJw8Z5qdyzCyOH3EAawNcQ99z+BPi++0T5ZNSsNuF3IENey4Dgmz
         dErA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523096; x=1798127896;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FCsWBM7uMwIQ/6VTu0XixeWGTtRlcWS8L7r+8CScrsQ=;
        b=XByT2NAA1lrZ+M3CqDJlY0YzAIMJSTAfK8L65MseYOE7+om/aFvfm5uCC880GO8vv3
         emKHI3spi+LlArp7Z5TmCWBzzvzYKnNnZGy/tHUOf8SQXJea0G1cJlyKkEqYWRK1ey6c
         +/s1uDUAnzxHnP0i6dt1V4cm6xUl/2M2+CFJaTuvP0tkPxVXRl/caKFfsM4BBtU4OXVP
         yrT7FSaIsEq1O+tQ9aUvMu9Cloq/EAX1zE5SnKroyVoOwUf2IgVK6eIMsYSsmrW/1lou
         X5dlM8E85oanK6gSaFeNjBiVCBQfqWSvGiL3DwjDPic8feLzcGiwx7Gz/WxY+3SA6XFz
         kFHg==
X-Forwarded-Encrypted: i=1; AL+hErFmeFMlVL+9iBlgGxjh4bbh+rKz/1l6YAks10ZRGWlAo0bHVsQp8l2AfKpJY+D2+LwUtxbo7D0Fkw==@kvack.org
X-Gm-Message-State: AB4q+uFNC1Xuzw/WXDHmnDEUOh30KjSOAm6EWe0bbS4FQqO3ZI18TCed
	SdIiUmcfP/u2W3tz/ZVrALxQcUG8Zi3tMmwyV9fo1hcGnj/dR4qq5PDN8pzTIq+FK7xgWivXTLs
	chVcVpw==
X-Received: from dybmf41.prod.google.com ([2002:a05:7301:929:b0:389:e6cb:b515])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:5408:b0:386:a193:9afa
 with SMTP id 5a478bee46e88-38a725a4c13mr2751427eec.11.1797523079755; Thu, 17
 Dec 2026 07:57:59 -0800 (PST)
Date: Thu, 17 Dec 2026 07:57:51 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217155756.3506853-1-surenb@google.com>
Subject: [PATCH v2 0/5] VMA locking API cleanup
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, ljs@kernel.org, liam@infradead.org, vbabka@kernel.org, 
	shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, rppt@kernel.org, 
	mhocko@suse.com, hanchuanhua802@gmail.com, baohua@kernel.org, 
	wangzicheng@honor.com, ast@kernel.org, song@kernel.org, jolsa@kernel.org, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, surenb@google.com, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: e35bn1xnu51o4miprfwqw4udp5jrr6nn
X-Rspamd-Queue-Id: D60A840017
X-HE-Tag: 1797523096-16064
X-HE-Meta: U2FsdGVkX1+OOA/xrcbs5FvNb/t60PLcFkkvkEk/rYZ5o6XTZIJ3EpiJIua1Ur//TiVGgdL6bVQl0i63LVZQLkek++tAnhPhYjqLIqx2qQIwPEevRWEiO23arIvGNgjj15VoFTk1CxarhpJ9CTWebvZzBMGS51SOXIpeU03/v236R9Flpj42udB2Unwx1sxY/4+gAFK3/Y0Eia1ZIdE5xy/KI3P9P0jGY3axJXIe7+8+EL6Umjz7/qByayPRIJej9MS3Dc24rMVuLmrVUhfZDTR/Y0zgH4TwtniNfaXg92zohvBYDnOa0tK7iDMIBB8KNjAc1mJjRo3NRhSCWjqgL1SmKjVBQ4mkpQicLxkNCH4ZOEtSM+y8ueLC3h3U+IgISQYD72Un0STeWpMMZkpt7GQNaFaXqIV8cXvu3PouHsv0ZrqUv0m1sDScdmP5VUcLgugUutQxm2a1gSxaZP5v57n3ihvgogKfDEcuNfQOWN6ChQl7f8dzDwbhChuucJCBanBp/jWpFMJCzvvQh7cZH6y7amLJdS2PcrFqDEJGOXvbAnLMTW/MMgfoITFwYqaTu78K06hOqlT3kJbgLhgpg1lVIU2NGv4eZSYv/E48GJNEW+h3fzHeLSstgx3pawoptJsy49B5OGl5h1bOUQlkb3wX5N8IvWkGW8mSV74c+G8iUdoDTyCDMoBYMhPYw/Rjj5ZIyzKSQgWZoU+AaeTTyBOzbsv9Gp32CiFrcXLxNXfv7dTSbSodAIoFuNZL+X2Vmc1gJaIuiEiytwhjLqFiMMWoMBRK2QGlKDrmqT3O9MU7a5beY3epvbFzh/hQzBwOQC2ZmDQyCKtSylL3G2TUxIy9DB3k8E2uYO2A7SH6HpzhfUTW4hPZK8jzT6vwEiXcxZhX09fAr0N4IDmGWDI2NVlLbpfJWJOq2p6S2Fl9GQ+Dna2FP9d7FwWZ3pa5dZDNhoModYhvIK2dmcwbd0M
 SSR1xQ1Z
 eisfsRkxemTZTtsLnCdC0WMJytXX8zd6oG3BO4QQOYsd43S1lKVVu/9asHYKO1QGrpxxTGlkdgVZ7tOFwdnVfT+jNch4zjWlHmqP8K+e8SXX6VzxJbstaF6MLUNUqwP6OUhFiU1KkKyU+XSyQ8x8Najup+APV/C+oWPU4tkF1ND9LfuwI3Sy2Osg/gL1km7CaUWzbHQ7lYC4yqoM8Ihi/1IIc5pJsRVRv8NNrHbz2o6fDZMpvywZxs0dPz1NzNVp8ry53XrQGoGCDifLgX/PQDQQzT/3pAnSpwlNJ39/pAA8A0CAGWL8VXlhCRlNLo5ezw7LEmOzUEKu0BaQ/f7R1zWy73aoq8iIn155m2kTqwHAW62p7O5G6N5q3Dpvby6I4rEc+f3JMj0AV/Fu0XQlHX+pvu+d3SlT9fz7bwHwvf5UxpXF1BjEv8RUDOsN9wZTQGJDV+RSzP+6I4rqimjoF1z/teoNvjGr/MUGsyW2zEKX/r62xg5yZekvJ5gpOcb7xEvoIJJD6zHkk/5wT8RGLLL6Y9BYHI5ubl62kYCpUlesEYWG6oCPB1JGKReJlwIz0/y3PN+ITFSJR7CzY8Ej862/kmkJObLawRC0diUi8+TL1IEZxpWqfdXBb2RTISgK9PSTmYiamqficPvIiygRWzTr8a6dNr1GnipyxMFuCoJZz9pFWJsyIrwnjLSxNryqDXLEaMPnhvHnbdUDatxJZdAWSb/czvaXe6XR8t0pAfl1bfKHWxFLqp7z2R1WfznsT4GzbkqF27d8qhiyHYGVK5jT40dpK/XdUURO9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix asymmetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read() by returning an
  int error code instead of a VMA pointer.
- Handle !CONFIG_MMU consistently across VMA locking APIs
  (vma_start_read_locked_nested(), vma_start_read_unlocked(),
  lock_next_vma(), and vma_end_write_all()).
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  struct vma_read_context and vma_read_context_*() APIs.

Changes since v1 [1]:
- Added Reviewed-by, Tested-by and Acked-by tags, per Lorenzo Stoakes,
  Chuanhua Han, David Hildenbrand.
- Changed vma_start_read(), trylock_next_vma(), and lock_next_vma() to
  return an int error code instead of an ERR_PTR() VMA pointer, per
  Lorenzo Stoakes.
- Added a patch to handle !CONFIG_MMU consistently across VMA locking
  APIs.
- Renamed struct vma_read_ctx to struct vma_read_context, added
  vma_read_context_{init,is_mmap_locked,mmap_lock,lock_next}() helpers,
  and converted fs/proc/task_mmu.c to use them throughout, per
  Lorenzo Stoakes.

[1] https://lore.kernel.org/all/20261214022125.150073-1-surenb@google.com/

Applies over mm-unstable.

Suren Baghdasaryan (5):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: handle !CONFIG_MMU consistently in VMA locking APIs
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  18 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 | 144 ++++++-----------
 include/linux/mmap_lock.h          | 169 ++++++++++++++++++--
 kernel/bpf/stackmap.c              |  80 ++--------
 kernel/bpf/task_iter.c             |  57 ++++---
 mm/mmap_lock.c                     | 244 +++++++++++++++++++++--------
 7 files changed, 443 insertions(+), 277 deletions(-)


base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


