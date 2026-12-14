Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C7F8606A68B
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fehdgfgd
Received: by kanga.kvack.org (Postfix)
	id D4ECB6B05B8; Sun, 13 Dec 2026 21:21:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CFFCA6B05B9; Sun, 13 Dec 2026 21:21:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C15466B05BA; Sun, 13 Dec 2026 21:21:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 99AFF6B05B8
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:21:32 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 232C91401D9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:32 +0000 (UTC)
X-FDA: 85540987224.25.9A53C3F
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by imf05.hostedemail.com (Postfix) with ESMTP id 68E03100008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:21:30 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fehdgfgd;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 3qFIfawYKCCsZbYLUINVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3qFIfawYKCCsZbYLUINVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214890;
	b=YNqDcXI18vhmaWIyGVrf2MUzQ/gPkzZaNZNNBShfMbI4q95azWFWG4d81+MhbCZF6gITkB
	9Iwg5vhH6hb9pIgT5Mc38p/H+FxlQXsILP1AbE6FzBPuvrc5qn3TeLP0nOiPpsvIhhyD+u
	gOM/ihpk4XLjZTrZTRdYfMCaQWq47pk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
	b=Y0zADC+rf4TVS5Iw28z/89uJkxI7IVtKl+KpDQBLerwSlj41vIo7PRVDw/kPEO2b49XPjY
	D8IjwTQcH8myuIAM/Up/20maidcQIYL9CQ1DuYG50nxXNnjnAgojeBpXXHfRqUsIta8YWJ
	uFSOwNJGGf96b1/IG0dKaQwoomD7AC4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=fehdgfgd;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of 3qFIfawYKCCsZbYLUINVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--surenb.bounces.google.com designates 74.125.82.72 as permitted sender) smtp.mailfrom=3qFIfawYKCCsZbYLUINVVNSL.JVTSPUbe-TTRcHJR.VYN@flex--surenb.bounces.google.com
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b608b74904so3341638c88.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797214889; x=1797819689; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=fehdgfgdT5W/ftEQHIkjAqJLzXO8EMG1GrX6ZioyI55MJ6IJDPSzCJr3dAlBOZsWrp
         TxxgTD3LFjLtUn6K0KqhSXtEAm98PXB4jMHsLwF2PVajWH8BoMXBXpLSssrUfRaamyL0
         QKc7Rqlx2T8kgI72P3SAGOOYlka/1L/KMjl6hwMm8378p2ZKbC3BHwJUYOSDoA5WB7BT
         53/2WYErUzz26WuHyEuIDxg/5fK1X5SGxd8yHeKt0zWk1w/TYkoKpIgZX+R5njPcjToC
         HEe6pU+PkvWUouCCergVBs9kTUVDUfuf0KJBzBOGsRYpDEHeEIQ6St0WbXT2c7HurMUH
         znIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214889; x=1797819689;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSTbKObd+kOTPVpamyJ6X3SDZwjGnj/M6WKAP0837nU=;
        b=0ijIvjhxSRG87sJFj/bK/o8VBPQgZ9LuqnEER+DCaaD/TrCDWQktZAC1rwo779u5Z0
         EQxiYfdRp+4iAG+dOm6jDytP2yzB0OL3aydjvH1+rVaS/VI9+9BhO20ZEpuSIgzYnYtl
         oj/FoygqwoxHYzj/MWt6gO9ckXs4jQz8npAtefZN4f8EY1nsZwZLTKcepWGjUVQOmYBw
         NNKkCTaRtCxKF5jj4Tp6AT8Fwvz6SI5geAxd/eXZM/QrPK+hvj4RpRN4GJbyGZzYQmhe
         433IUzKyFMYnET7AgUG43ZH7NjiPczb3ecFoMD8+SzXR7vmD2E3wR6nmOAa1SiGcvAFc
         E1yg==
X-Forwarded-Encrypted: i=1; AL+hErG19cU51IoxQuhhQvjZufzR8fNUFXCJXFgxpTypkH1drkWX4dpUJHNNsNutWRi0uYrnIf3XImHRyg==@kvack.org
X-Gm-Message-State: APuU4Z8oBTYyo8U+lb/SgUkzU97ZhQo7msFzvCGBu0ITmU85fog1bdNY
	3jfkGpzNCfq1S5BLkIQiXAmcNoobzU4JN5eVAxH0VzNWHS2vULLY/B81yfQNT9jL3BS7Yz7azsr
	JAIiKTw==
X-Received: from dlbvv1.prod.google.com ([2002:a05:7022:5f01:b0:1b6:12ea:ca78])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc1a:10b0:1b6:21d7:4140
 with SMTP id a92af1059eb24-1b6252bb739mr3582499c88.28.1797214888735; Sun, 13
 Dec 2026 18:21:28 -0800 (PST)
Date: Sun, 13 Dec 2026 18:21:21 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214022125.150073-1-surenb@google.com>
Subject: [PATCH 0/4] VMA locking API cleanup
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
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 68E03100008
X-Stat-Signature: 3zk3ieqdqtjiguumzkjzh8f8anzc6jfr
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797214890-467242
X-HE-Meta: U2FsdGVkX1/Bt6kqGu3PSK9r8YLysq5NTGVHFvZGqxyRyGHVUsXTWdqdI4fTTKsrN6gsKaDLc7wbONYplVOuC6beR+x9Ndcuvx+e7phrI9gPOB5N4PqU6MLZTYVkRqwTvpEU/33b7Unr/e84P2cj8X/NjtavxFCUmJdMExXokuHVCuDuXju8UZkJQLT/hroJ194QomSX1JzvRXxkO6CLRqJfv22Bi5MSGDRch/ES5H42IXioliNfHRneHTfPQt7uyAybF0ecmrXyepL3HCkdxQRx1BXLsgGzkB7EYB4fntqV0rvspooN3ryztSHKenk1eCKhlrTPtzBEkUxSEShENa9QJVfdSLiQ5IZYLi7nucOrwSnHVbw/9aoot7du+3pil9eDgKy6hmEf5K4zYIWmvmCl4NV7QzF2IRap/knbGVEQLgUcdP+wuuRk/zl3q7aZQqfU9DlahByPcMeaYRWxSI2G5iik0MPa+u2OSz/abd6D+eRdQ2OUM4j2yST6fZwMBCa2aYjKDCIYeSOU1lVcPdVvInco5E7x/J5S4hd0+M30W7yn1B1keaOPxCZkHirCrosKxiEnJ2x21Azz8iKgzk6vgFvsakDEGgnRtB+JvROYlMX3jFXTJfAFToLWy3I2eWy/AaG49xDkMhcp/RgxwpF4zTt7uh1vwXKxTNVaDdph2nH50U4vYxTtQM1JQkyKnli5a60mrzlyumBxwfTKdl0ADTEECyDgtGYOZvAF0eVSRtgw35hNw9Y0W5RFxEyBnzNC7XAhB5vrVKXDzjQK6j2IUw5kCpCesC1/3anhGkr6Sd4RtpyvqqbqCwibIKQSchJewCGFGuwG6uHWnGh7p/ECnwtHaB5Kyb547QERWxyXYk1h3uLA63e/uO5hoev8sWt6ZyT/KrMSNkp5LgzzW4TYDmsuixfphb6k3rVK2lzM7Z4McKJPziV7SgHBe7S5bOjkIwtVeJz+z9aRuK2
 ZrV6GcZ1
 J2HSIZDSR71jdqSjTptwsqnKkfzV3vkTaSa3+xW4bqo+KBQbA+x9hkz72MFcBt8TwEpG+52bhzCLthwdAIdr/WkETT+oknBftT18qR6czIR+zZMNQUOAepd16fjifIKZhWZ83s03nbVf/n4Qam4wGar/rO8zo9pPKuE6ykZ5yOOmWSaqxWcawA4zGFMkUEFDdIYT04U0u/mkEKqHXDglQzpOvtl9CEa45B8pJqpnu6qk0YXw6LLrXuFBRQTC2Ty/uICzgcPYrFtETlaS5EsVYYP5midQ9AbYt6/QTWylmcPF3KAJN+9r9vpp/cMgCdhVHRO8nrG9/C6UCrOHj6S3UXeOPkq4kNHhLifKU7Mmwn6SNXyxQJWsrV19pKpJ0usxZIc3mfYOFZ0NfaSgEzfgf5Xts76OB3JwpMYik/qUK/GmUuKFQ9eC3b06BI0cVpbij9k1OmX2e8AqQIBBIH4QPWSQqssC0az1hrKiGhzUDJE6+SWMavdqCSB/ULFjhle6TIe+k0aOz7cw2wo3ROWagDx3hpb5qXPzN6XEfEKPh2CV34a8Ifu/LadXeNoz08qrvJvbpWrlFQ47r8ROc5SGsYlZzmWPNTDehP9gRKSMiIikm3ZHDwqx2id8404CQz9Rfo5shi+z4rR2we4GBzSavzvHKqRBbPoT4HHaiEaJ75ELDbSDRuaIrH5QlUBVM6kFx8pE2It8Y8AylpUNUdI9XmD2QQZIb60mEGCRpZ+AEBqWaMmCJBsl5wOF1oXCqyVR6qpDuxacufOzn8r5CmWKhqPlHAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix a number of quirks in the current VMA locking API which make them hard
to use and maintain. Consolidate duplicate locking code:
- Fix assimetry in vma_start_read() which requires RCU read lock to be
  held by the caller and might drop it depending on a failure. The new
  implementation keeps RCU read lock untouched.
- Disambiguate error codes returned by vma_start_read().
- Refactor part of lock_next_vma() into a new trylock_next_vma() function
  and use it inside bpf_iter_task_vma_find_next().
- Consolidate VMA locking code between walkers in fs/proc/task_mmu.c and
  BPF's stack_map_get_build_id_offset_sleepable() by introducing a new
  vma_read_ctx construct and using new vma_read_ctx_trylock() and
  vma_read_ctx_unlock() APIs.

No functional changes intended.

Applies over mm-unstable.

Suren Baghdasaryan (4):
  mm/vma: do not drop the RCU read lock in vma_start_read()
  mm/vma: return distinct error codes from vma_start_read()
  mm/vma: add trylock_next_vma() for iterating without mmap_lock
  mm/vma: add struct vma_read_ctx for VMA lock or mmap_lock readers

 Documentation/mm/process_addrs.rst |  15 ++-
 fs/proc/internal.h                 |   8 +-
 fs/proc/task_mmu.c                 |  72 ++++-------
 include/linux/mmap_lock.h          |  72 +++++++++--
 kernel/bpf/stackmap.c              |  78 ++----------
 kernel/bpf/task_iter.c             |  55 ++++-----
 mm/mmap_lock.c                     | 190 ++++++++++++++++++++++-------
 7 files changed, 275 insertions(+), 215 deletions(-)


base-commit: 1c9340046806af8ad8f7c53b3d05eb4f9dbf8a14
-- 
2.56.1.987.g2ec0ab4260-goog


