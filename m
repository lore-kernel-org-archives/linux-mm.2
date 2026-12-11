Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B744606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RDv1+wjx
Received: by kanga.kvack.org (Postfix)
	id 2CBF26B05B1; Thu, 10 Dec 2026 22:00:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 27D016B05B3; Thu, 10 Dec 2026 22:00:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 144EC6B05B4; Thu, 10 Dec 2026 22:00:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D35176B05B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:00:48 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3890040901
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:48 +0000 (UTC)
X-FDA: 85530199776.18.69B0751
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8556440004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:00:46 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RDv1+wjx;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3XGcbawYKCPcrtqdmafnnfkd.bnlkhmtw-lljuZbj.nqf@flex--surenb.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3XGcbawYKCPcrtqdmafnnfkd.bnlkhmtw-lljuZbj.nqf@flex--surenb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958046;
	b=c0UosLBFeD6xEWgj4V/qotI7RPAX3CktE6HiQ7xW5p1YKRGK5CKdcMOr4u8sdndRL293V6
	I1Sm3mZdWZURHwSn3nQ47NpS2hyGE3GS4IONCGGN5TtX/3MABII52B3XL3EQBUs1/RZj46
	0s7Kus0pIcE7yjv5UuThuTAj9eywLXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
	b=rADcr3YuTBn3ar6a1/bLOUZrFwzwCKvLTniLHiR+6XxXinFlMhzsU+QI7aIDw0Ak7qvsmt
	dKxjcXPI5A03YZINln9SXgbv0FzZRmvsSse87/gdetQhJrSXmgEXVqy7HLMyUIgNO2eHrk
	gpT2wunBr3VQZavJg8sDhfDPBqp9c4E=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=RDv1+wjx;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of 3XGcbawYKCPcrtqdmafnnfkd.bnlkhmtw-lljuZbj.nqf@flex--surenb.bounces.google.com designates 74.125.82.69 as permitted sender) smtp.mailfrom=3XGcbawYKCPcrtqdmafnnfkd.bnlkhmtw-lljuZbj.nqf@flex--surenb.bounces.google.com
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5cd84292dso15340c88.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958045; x=1797562845; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
        b=RDv1+wjxQyQhlQVaOO9V6zvpYQEB8MFvMFMfqVaJds5sBaKshxAiGsdf3FYETMpTlT
         VBGjOOlLVVLifqa1Udlrlb/B9uUUdgD063Ff9sLO7GiQSJWWcbSUVUkD/EPHtZgsXj9l
         OHx0j3CD8r2s3XBW0hly/Mtj736GbV/Fl6ueoi9MnZj21Dc4ljn4fXCQmvKkigSUFjNM
         v11GVBU3G54njaQM1k8HtCK0r5P+h69cHs9H/CYVCe8Hye6A5ecRPV8HArxzCxWsYNlB
         Sx5x6bPZmjP/hW70gMIzrH258UMQcSRQbYvXweLqn3+AhrLQHBUhTweJMyw6SFpQ7lda
         OZyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958045; x=1797562845;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxjxW5GiaBchKxEwwtfqUrJFHJX+HwdTIZIROrIrEXw=;
        b=Hkrz4Lk7/V5+IzVK+QFdlyPwsPq6YZpIKwTO213PbiWMKUxQ1eRCmXPutZRcWBaT7m
         hVnbaR2cuoBBg1u+tsleq/h5U0VBcIFghKtil/Cu4laL/dn1JoRgqxJ0fiBY38JWuPGC
         ZTmocYhhvzZO+0EYlJ/TxUe6COUTaHYEUdju2Qb5oT7m86+MBDlTS/cmuV15NZIuD8GX
         GzbBt2moGQY9C4/iS3dL7b28dPDwLkIWBSGt+/UPnptxw6AZ1tg6LOiyoQOe25hfWvAL
         a0FTgM/oDBESwFcYdJMUNCSl3wNr1ScsDG1/RSkGrl4JSaXtGArC1N/IRQEVeUm/dL3S
         JLjg==
X-Forwarded-Encrypted: i=1; AL+hErFBNUbgfs9F4JrvnBKkMztpnXcsMLpsmoU0Jx4bKEiqY6NfIVpEWPUJCzbK3j5PPt83p/R6Tew+1g==@kvack.org
X-Gm-Message-State: APuU4Z8W9vJr9GYD8gr1QIOhPcRQJM3pRk7xiyF4sKcddgwLidqR2RV/
	FT7/IlPYx9dLTgc4D8zicjpoIwU6VwS3sKh86HCyDWDaesP7Ursz+L0S37hHMbF0ggjI/mI3TQ4
	5Y4d7Hw==
X-Received: from dldyr5-n2.prod.google.com ([2002:a05:701b:4505:20b0:18c:3061:3bca])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e4a:10b0:190:716:4822
 with SMTP id a92af1059eb24-1b618e73552mr228427c88.8.1796958044698; Thu, 10
 Dec 2026 19:00:44 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:38 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-1-surenb@google.com>
Subject: [PATCH v3 0/3] alloc_tag: fixes for module tag area handling and the
 show_mem() report
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8556440004
X-Stat-Signature: 79b9i4zfi598hokmm3k3creeagk4o8j1
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796958046-56719
X-HE-Meta: U2FsdGVkX1/HwexO0SX0AoaNNcYoMfFwwArjq8ELQiv4AJ5CSW/xxx3sx2fuChu3lMVUwr41iuEAVDq48/f+Gj6wzt5Ut5VmGWl9VduqkbbEdRAxEd/VfrQAEHLCSUO5PDVJNn9av/xiKVLrwdwpJLB5ahItUcdQslBNx6tIbco22ynHly0n9QRCjoer+7TPvJe4f/mXcWfFO43y2ST/n/AW4kTAO9GIMxRpIO8teCf4Hp/J7Ih9yZuU6Cvoeo1FZ/Hgq8AuuOvb0H74zAkNy7zz7a4Fm7nXabpOFEIZn92m7sYsVJdIfywQFdVJNU0DL7nAjdRzeYdQ+z/h6GjqekYVCq9BVYlwWytOJxGKzUu+TxIP6iMjawsD4dcypHIpfwKsoDtaereThrGo2FsTxCOwZU4vRrlidduDSPnrzwsEW+YBufN5ivwJRF8WpjgmuBW3uQTvulDt48Em0psNL1znRr3YJ9MWx1RHhzTEXTVykI9PbDv1G9UKaDbf/HeppVPLbKzA92o+S2SMxks0udIT3hegvuyKlvSlILV5m79c+u1a+T/mcjMMUNUsu0lKJlfERPOhQmqSeEf6w57ZgQVKRkgbGajuXk6uHWcpZPtH06wEGZMGrcFXEa5NP1BTmS5226lZqn6I20g/3+2YAMMzlM0yePYMJxwQB9rTZkFnU3h79xRSt51nubdK1uDR+SH2yDH7uWJfat09a1ygVnShyr3AsPG5Ar+UfwTEwaYI8iIjFZRZ2NnM67bTaIOZcOGXMO59njD1tS0jLzPBKWod1AgMCPvnhypzWwCSYmYvmGSaP5arC6RQ2SQZaL8ruZ+/wkVj8K1Ha+S+zoaYppv7MGkPf3CroWvMQH/Pr4vniRYl+2xjIgpzWJy10Y/PTDEgrrfYXJusySJzuzCGXe48DHMkuYBUuV3a0/m+0D9nUmbJSxF/mw18oSxQoEbR2eSJAqjTa0gTVsBGwMc
 AxiJLCjd
 LRCvflLZb5CIvAiwhz8EU98v00NHAj2GOXea5GO0sbTU7s3UVZ7vwdjYR5EBeOWV6GDqxNfWgMQkd+GLhPWZCTxl9D7MHtmot6TQUDiT9ts4VMccWN+LE6Hh8c+fyI1EK+2ICM2Y6ElcAfHUMILzjXzDY0ZeWXrLYx+rIJz/bXzEcKALWDFXb6t1JzvVwUz5zcZuFCXe7JflBeJIa7YQntjysi93GZYJZiy/VBKLMNT+SrwNZ0B+KyI4+4MrH5hGFPR1vnWIbvSHfu++0ZZbdHRV9AzFz5gVV1fJqrZ0pPcEVsd7cEhUKIUiVdfH0GgJ75P/FyDn5kuXyAwzRJfOTgV/9wYTNy0fhoxlrSI9Z4Y5NkxdJLTPVCUE2FwL4+z7sPItlaziMtXOP/bgvN0tULNjKU4DzUafJP3bVsgXS68Pg+/0MbnnxeNZ6fNgw8tC7w9jQKkFgbhZQAOhCQ0slI4gf6RTyExc8zVedToRfy53BBnPY6sGVC0ynEkWo/HbXsFVAN9UX6fI/U1sve1EnYWC4hD8x+CxzcrJVob2tdnglzOlgulOtRFHCfj1iOp4VZ0/YyA7gRziVf5z+VC2kdsVf08go6M/krBh7/bU3PahPu+0yvuAI+COJrAWw/tUkNSXG4bO5foAMVeShVU1/cRfGyn/dDBjinR3ycFZ0Frc69e1tnNYIrwD3SK+iQDORV8BePNPKQ9PC/u8e98Od5U65sz7o+BafMNVBIi89hw1jFin1+f0uXMalBQxq983Kl5JFZq6pf+MNOWzv+NS3+50tiYTfudxcoyA1MLbbbJmasW3I+Lm5Z9SBQp0NGZukUMCo6mXYvRi0v2k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in memory allocation profiling which were
reported by Sashiko.

Patches 1 and 2 fix the error handling while operating on the maple tree
which tracks the areas reserved for module allocation tags. Patch 3 fixes
the locking used by the "Memory allocations" report in __show_mem(), which
can be called from any context, including hardirq or NMI as well as on
PREEMPT_RT. It also moves top allocation reporting code from __show_mem()
into separate alloc_tag_show_top_users() function.

The series is based on mm-unstable.

Changes since v2 [1]:
- Added Reviewed-by, Hao Ge
- Refactrored top allocation reporting in __show_mem() into
  alloc_tag_show_top_users() that holds alloc_tag_cttype->mod_lock

[1] https://lore.kernel.org/all/20261209020219.509452-1-surenb@google.com/

Suren Baghdasaryan (3):
  alloc_tag: preserve the error when reserving a module tag area fails
  alloc_tag: do not leak module tag areas when removing them fails
  mm/show_mem: avoid unsafe locking when reporting allocation profiling

 include/linux/alloc_tag.h |   8 +--
 mm/alloc_tag.c            | 115 +++++++++++++++++++++++++++++++++-----
 mm/show_mem.c             |  35 +-----------
 3 files changed, 105 insertions(+), 53 deletions(-)


base-commit: 65d3f40242fb4fe895681d992c413336cf2ff910
-- 
2.56.1.987.g2ec0ab4260-goog


