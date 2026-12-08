Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2AEE606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 17:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3e2C9YD
Received: by kanga.kvack.org (Postfix)
	id C88D96B05B2; Tue,  8 Dec 2026 12:02:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C38B26B05B7; Tue,  8 Dec 2026 12:02:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B4FAD6B05B8; Tue,  8 Dec 2026 12:02:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 47CAF6B05B2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:02:09 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CF1E240174
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:08 +0000 (UTC)
X-FDA: 85521433536.19.D8BEF5A
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	by imf05.hostedemail.com (Postfix) with ESMTP id C0038100016
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:02:06 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x3e2C9YD;
	spf=pass (imf05.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.43 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796749326;
	b=u1C+4207Xo7xUIO0+Na8mgyuq3t2mLzlckpve4l5ofmrwTABtFTLSrkcLaRL53o6KX0r+F
	3f3TOoIr0NcWqfQbH7rGzJ+w0qguWQf1/LXPylJdH1q94PAMYZNoU2PkDsbJhz2gFi0IRc
	dfDhjb9UJdcTMc6LgZR+ljNEsv1eJqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796749326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=23dmWl1mFKzvmmCdNrF0J1JMHuPgOdxennWcnpegvq4=;
	b=rQGq191a6E2L4LF5fWxzcCutuYIcKeQpK9+1Zsf+k1G8ttPjpM+YqoCxcpgDX8ha9SF+IE
	3bVXH0MDy4nllnxFol0hbv4pPciQfFLZk8feQCAAo3nNzFqzMUKOiSGdQZijhwVi5yvptB
	Q7La3xJSXqWM56ez7iERogvjJ8oFahM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=x3e2C9YD;
	spf=pass (imf05.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.43 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so1080377c88.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 09:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749325; x=1797354125; darn=kvack.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=23dmWl1mFKzvmmCdNrF0J1JMHuPgOdxennWcnpegvq4=;
        b=x3e2C9YD6bpWe/O6FIITbEEAYsZzQOQKzQheIyrgOQdZ6fWpgkXGsz14GrXC+44V8d
         QkJFDtyQ+9Qonxv8xvC0zTWRbbnTQ/FHWuawPyfvMksGD/vRnFmwfDBrS0CYwxpO0ENO
         8GbWotQjzvfg4B9MmwC4jQWtEybxvfXjLGUdu0ZNvW5TArjechZFg8G8J/r7EBJuFLjD
         BAFaPofshoVfB0Z+LTAUVi2eoY9xZcSH6z9AQu5cq5WvNzj/V3ffrBAwSslhVPC1ukf7
         m9OiKFMKEu/bXWRLfRbuo97h1jlfvRcTArM0gw/Y83YC5prVI6c+rbNAIPCN5U+sUMkA
         uoig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749325; x=1797354125;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=23dmWl1mFKzvmmCdNrF0J1JMHuPgOdxennWcnpegvq4=;
        b=1KhJ5pDOZqqQxdNhWOzsbTnebZWqk71rzknLptcF9ciEPWmESYcjrajDAGnt9o+k2I
         JizoSRfxEr8iuKpDBMJGA0Atu+H7UgpURxJc37uQs7L1Vziru1gRHXVdedzX+5l6lOPq
         xjOXpnam9C11+NUcWhVXySdqgcdMDVzwZsg/MQcjNfWLaOj+NukbP3BRQu+uvMu0ELTn
         eJzL3+2r9BeZZyaNYPx7yP8ebqLX/rl4AsgdIaMKoGqLRxHKI7skMg/tN05u7mMGXD6g
         IPX8GCWGhmt7U1u0kUTTI1ZjIQ0mOrrw/WfPmWeqZNY6Ieds682MWqiPEd7N7a6Ll9GF
         mn6Q==
X-Forwarded-Encrypted: i=1; AL+hErHMFx4rAoinRcnk7jzjCvv4cUuiz/Khqz9Ymk+2zeeE8oE8DeLp7q4Xe3Gt7v+o5n9OsYV9TNgGtw==@kvack.org
X-Gm-Message-State: APuU4Z+yHUWnXtRUExkV2abKFBpDYQLVFip+qMI2H2NVLx2cZfU1D0k5
	szzfxRyqoakIpsyuHH8oDBJLIOTqASEAkisgrgmXd63sKK37bxym9c5B
X-Gm-Gg: AZFdTZdCmOfut9Pf3fsqclcyuSn02v4fzKlZ+ZfOnTm2oOSNg/x97KmNKGnpvDt5YJe
	dqW5BtXMw7rJqHLVx9FZy8Izzy8jw1M4RksXipDwrvD4GCzU0YEiH+fiKev5EN3z8tyxJ3u2JKy
	MyQpouHDwktdJub8DR8lZPpkIKvekajbIUoTpOvR/PFDJ4z5lM7QPllNB0+ROZL126bV4Zys9d9
	mbYU+i5Tv/6fXTgYU+EYgq8N0UZNfu9S15jtQpYFzSN8DS3G4nDa2ajaICVG8ledF+S7t2+WOG1
	33CZdvZ7h0Q/p1eJIekC0FMAZ9FQJz/b2gxNa57m5598q7x4bwhG8OEUpAqpQLbfd0IW7JZunjP
	Zf5El1z7iP0259xgSF6L0RNWqsrca0d89sixh+s0mb+eFq3amx9rwpBduM9P91cSl/LsOFk1+DQ
	sjbTzUBaA31jE028ZdR4mSAhz23grCUrtJnob/QiCa7v3hTn3+ycbvRaxu7sW2tDFx4N82Otipj
	3QomYeAfkTlVtGkaXaV+AmzD6TVunZdRcQ5pLM0uR302f2tFpgEprlsAroLVq9P8EX1QiqoJKDp
	lttt4cN+bY2JuxGSnd49qpUgZkA+fYpjdsgDSRzJdZ76fnIRsJyuqeM1Hb02MRToZIArMucD14v
	GeiE7
X-Received: by 2002:a05:7022:b159:10b0:138:30b1:4c00 with SMTP id a92af1059eb24-1b5d705e185mr13498897c88.3.1796749325236;
        Tue, 08 Dec 2026 09:02:05 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:04 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Subject: [PATCH RESEND v2 0/4] mm/slub: two small cleanups and a small fix
Date: Wed, 09 Dec 2026 01:58:07 +0900
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NPQvCMBCA4b9SbvYgvUL9mO3qoKM4xOSiByGVX
 FOKpf/d4Pgs77uCchZWODUrZJ5FZUwVtGvAvW16MYqvBjLUt2QOqLE80dnoSrQTo8qXFT1bj5m
 nkhP2bXDdsQsm7Alq5pM5yPJf3OE63IbLGR7b9gNu4pgyegAAAA==
X-Change-ID: 20261208-slub-calculate-sizes-dead-return-61fc393f0f72
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=1596;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=j29PbVAJnHP6VfK+VeURV9qOQNhq65dYhJVOgZef2Cw=;
 b=ygZgWpfLq/HxEteIDmt2fl6Lps8pbK3RnG6M72T4Djw1uTlTNu4Ti15E2aSsDT6FlJtB6n6Ov
 gxm765dyas2CXEwEYQn5TfqHMEyvTrZRd/itXvVyC6dz2El77mBahVh
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: C0038100016
X-Rspam-User:
X-Stat-Signature: t4gc9hseji16h5syoooqph4nizsr4yj6
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796749326-27011
X-HE-Meta: U2FsdGVkX19T221vKEkKXJjN/CVRqDNzCYRK3qwIztZ+jzIjDX9iwiRfJXVzbAQ76ovz/zVWXkgejHT1GjdY5SMdZcapY3vUCvqeoAk3OFzVUNtceX3HD3lzLkrgolcCDHYI0s8ylRznJgCUHnLgxc6GMKHuM574PJFbGHJphl/+FVukX1CHsB42WxMiZPiTUl9laB8vETrS1fJcDYgR9+tMAgcb/mfah2ScnTFHoC9WI0vQOn4JDiWYjmtX6m3KiTuWZS5Pao2nQqCwvcPDQXS5HFP14vnLc8nC6xU3p8JgWyjPcXBw+qeEj3QSjrVSIwUK64uk4Ru5PVZSfUqp5qM52BNkfU/RmsEErfEjgamVDJcSN8Au0Mp90oq1/HrTFu4kPIbUJw1qsEfu/fEd7g4BTNu2U2mRKxjbo7izgOT0FE8v84tRiYPFVRsF5LjYOxERabq1AEdDUCikocsCX3IyMkgMc82DNw8rEFDmv6ob95UXhiEUU3KNVYEJFbA2Szh6PWrPTyVyfQGRyi4mvzXPN2fHJE7HeGYIJWZKXikBTvyTOzBvMoLlFmkAzlSKRvpWKosv/yv3BhfSfWqoqEe9facxXV87ik4Sa3jSb0LipqLfGYhJLFIEgfcH5odpGXDzLjb5ayJTg8uMvxxsFeOwuNaNNBmt/eMkZsIz61MCZDXacixYju+MBEHw9v1+HPpeqaVu+MWGAFbr4CGBwiLKc+vaFN+asPYTMFTd3CpLRbKxb0MkqF0eOJqxH4Kkm9WyNhQuIp35C/NSsyrNDx+1Dq+gxt/uEIrsVDOA7GudhNClKy5s3dJQPMTlE6bxan1n4OYEyEeh1TR/cOucW6Ad/1jBNG3lXF4hgOLYpHfl56efQWD4DtJVRyPOS9pIs8cG1Sbke6F3n+IVaw164Ksg0NZeOkMsNPs9n+mTGw4lx8KFAu6XdKh+Rn6/uYXUMJ/sWx691MwBX1/84Zl
 Yb21mF2T
 uB9t6RU4MsqwCD4Y5Xpkxwm/GUdtN/7I2TdTTHvLxs/towmpfOWJ1lxqgF9hUQL/+VfFxoSMQJiPERGkFIbO/FQKGYveYWejI1EFLg5w8Juy7q3PEAqca0zi4zdAdNvh+JTjpySgaRqXwd2+oJuEaz65bDtffLUIQxDupcH8EHDJZ8MbPwMCwumtPhUi5uhF4DemZkShLUsniNkjrEfH7qDR+Daf5q6kHS+rObx/0eVONJYfHnFf5jFgsrPF3qgwwh1i4OgaW+eGOzZmKHEctnV2CubcVBr+lRD8ME+wBLoSFJ1mVRV6IEzg+BWwtxcEmHqGeOHJv8HDbPZS4WW9If55rDpiSTZB8QCUAUvaSDGNZFMzSIMsjtEoo0qUwaur6hJl2iqlqcRek1l58lkyqUkOHtrCDQxEmYkFzkKSi/OQePppg5VhMnX/N8inGCAyoFxRV7AgVsTvZDIgwYZVNEpj/+12cHImuG4zWdkE6f3LKZFyQdiEzcVpT2JomhbSOYP5EDP3x+CWfFV3GuWkNGwaEjA1wDlW/e3WOowa+R00AkW6vzUPVGESxdYkCrrYLUiZBqVKpWwgOODHs5LxAadBnxqZEGZVURXzBZ+eUzShreVgMB0ONQa1O7Fmu2+suSKLeVIiNvrgLq+3tNIUJjI6JMQ+SXkweP3o9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

I don't know why Gmail blocked only the 3rd patch of v2 [2], and I
failed to resolve the problem. So I resend this revision with b4.

While reading the slab code, I found two small cleanups and a small fix.

Patch 1 removes the always-true check in calculate_sizes().

Patch 2 uses kmem_cache_alloc() in bootstrap() instead of
kmem_cache_zalloc().

Patch 3 copies only the requested size in kvrealloc() instead of
ksize(p) bytes.

Patch 4 adds a test case for patch 3.

These are *really* not urgent, so it is totally okay to respond after
the firefighting is over.

---
Changes from v1 [1]
- factor out realloc_orig_size() from __do_krealloc() and use it in
  kvrealloc() (patch 3)
- add unit test (patch 4)
- add reviewed-by tag by Jose to patch 1 and 2

[1] https://lore.kernel.org/all/20261201165256.1286791-1-ekffu200098@gmail.com/
[2] https://lore.kernel.org/all/20261207170310.2766044-1-ekffu200098@gmail.com/

---
Sang-Heon Jeon (4):
      mm/slub: remove always-true check in calculate_sizes()
      mm/slub: use kmem_cache_alloc() in bootstrap()
      mm/slub: copy only the requested size in kvrealloc()
      lib/tests/slub_kunit: add a test case for kvrealloc()

 lib/tests/slub_kunit.c | 27 +++++++++++++++++++++
 mm/slub.c              | 64 ++++++++++++++++++++++++++++++--------------------
 2 files changed, 65 insertions(+), 26 deletions(-)
---
base-commit: 0b0985aeb9979c5fa5c3b872cecdf97ed4ed2b3e
change-id: 20261208-slub-calculate-sizes-dead-return-61fc393f0f72

Best regards,
-- 
Sang-Heon Jeon <ekffu200098@gmail.com>


