Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE0B2606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 14:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVaZwYUC
Received: by kanga.kvack.org (Postfix)
	id 9C2226B00EF; Sun, 20 Dec 2026 09:27:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 972BA6B05B0; Sun, 20 Dec 2026 09:27:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 888FF6B05B1; Sun, 20 Dec 2026 09:27:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 641396B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:27:29 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D674681152
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:27:28 +0000 (UTC)
X-FDA: 85564589376.08.458A11C
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	by imf02.hostedemail.com (Postfix) with ESMTP id 35B5B80005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:27:27 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EVaZwYUC;
	spf=pass (imf02.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797776847;
	b=kYplUmlzP4UfFsIakBiERKFWVi938QoyPQMhxS4JB5K1bwSJpAs/JNdg7GpqhATqhV5gjD
	/EQRqCWWnE7ZnY619ngYAFprxcbzhv3Jz5AtuNd3Y88Wh/sbCAMT+PqwIlDEfn0hkk4DpN
	XkZ+zGPIizwgh9kxJjqq4OB9B/lleCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797776847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
	b=I8hu3Z0E+pbP2z8mskQLK6+rWyYUS8GORpxCUpaJSxiQgew6hExLIsG4jAC3dzZKK+xQw/
	jVbuYZgHYcWOQGGFj7DXpoizFNiBqkAePGJHvGtH2TPu5AKNzKsCwPpXR9WnxbsQS+PeKo
	rs50E8DGA6byc5w+ptY1SQhf/y53uwI=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EVaZwYUC;
	spf=pass (imf02.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f717c96531so2628305ad.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 06:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776846; x=1798381646; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
        b=EVaZwYUCCCpESMxiZJ57mV7ApAEX8b4wJv+gRRTWMWgscTC1U7INnQClai6VGsomNV
         IoFfk2hI6SjzMiSVRVhZrYa0D9Zq1ahTw9bJj+tGxZzlfg5K87EH0jCWqqSmW9UW/Zk3
         TVeB1ueGBu2uAHxJ2in9241BZxWI9noPdGVw8yxqTgYMFmSjAzzMqfBMa1vR2/OwPTdf
         X+vM4oQqzUbFJ9oWDkhPjSQ86i/dNGDPLvt91yRdeTHGl3RuSDhisFf7mFh1peIGabiH
         A8N3bVRvvMb3CQNc/Alv5Y/bDfpD9/l00w67XImOrwGQmalANRKxe1hcnCtLDcaYTPSD
         BPFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776846; x=1798381646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G1ao4WETT76BVWMj5vhYY/SuSTJQQwbAV99QAzW4yi8=;
        b=EFL/Ok4pSWB/59UQtvMuERFCETgAu2XtINFKWitvkVLomwyaU5dTI4Z3v3lKFNoWwP
         wic4hKkTg74uca8qC22p6oXKZFdIWzv2GBZBfRADfArmekKBnfxKLgMQ8HZB0vsDpGKD
         MjkPB4M8aF3TcDQIsIfSjroJyvhiwvK73QV36kBIfDAsuOThW2GK4TNpvk4AL+xa4Wcw
         nZ2pgpMpp++OM74Kd+fNxAQAmRZacsSHOTSUG+EUSMc18Z0wUYungAveSGpq0AHY18i4
         mrFZgJiTC+0ctUb+Sb0CPbGDM2uXRxzXt/YyFFXEXshGi8qOxhdMeMtvGxP40Y1j/ViE
         q8xA==
X-Gm-Message-State: AB4q+uGBsPP2BpLEOWhuB3m7MHk7yFHxBPOz/3DiXqv4W20w/S4nPhZ6
	FeTsRgHw/WtVmyre4kTG0liqAF+y5Y+IIduxyzOqdsxRm/59ma1ZneWORt36rbEHVjGRnw==
X-Gm-Gg: AZFdTZc6cbJoK1rkSetWgcFwJtLHXWS72mxJJjwkZ0sniFJBdRUaNhUCB92tk0duNr+
	devUjNhFXge+VOvGhEPw1j0nzhAnUN+tgy6a5U9hmQ5Db8/m9nVU/+NY46xHel7DLLDzicHoq5w
	GqeWDH+c+Wm5Rg/ZpGp/JSOLZGg+rLa0UYmsi+AJ+e7ih8OhYb0ob8G7WedocSbXlfwS3gzTB+y
	em+0D6ZcTLWzk+CSD80vrsS8nO/XbeWEuyXqxzLXWmeLMjtXQ1RQtJJczmPSasFHpWFXfxZT7ZF
	0FIjkLQDJ05oVAR1dLpW88fy2rz5nblhhf+4FbBKxWJBXRAPu+QI75GRYatnP12DE7nGnyOz26S
	XMLD7ZIALefzChq2xalkLKTZA0gCWxNYDbnStZqlEyGJVZb9R/XEMjZOSxF0MGhIUlAsUdUmmys
	sBDM5Co7L2UAn7a+47v3MSx2ZDwh/G/OHuri3RGDgyZPQoTLSvSuZY+kIIuKheA5vBsRpIp7vkB
	yf/oNSPDdywep3VEd2or99CzkumhMkmNeYgcEV4zUInNZAoqvmOihAIF0qnDMdyVfzrLFER+muF
	CF6oShvasVzuuHWAogPaGJw0t9Fp8iLTd66itauSf6H+u5eE4bDOZHfUsbv2yikUDc9KLXWhNSX
	zBtABUA==
X-Received: by 2002:a17:902:c94e:b0:2f7:202b:1da8 with SMTP id d9443c01a7336-2f7202b2519mr8822725ad.22.1797776845985;
        Sun, 20 Dec 2026 06:27:25 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59ff74681sm18474875ad.50.2026.12.20.06.27.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 06:27:25 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: mask the off-list bit when checking whether swap is full
Date: Sun, 20 Dec 2026 22:26:52 +0800
Message-ID: <20261220142710.2727-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9jg1h5ispnn8xeekwkfgrth4zrsy7p61
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 35B5B80005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797776847-779304
X-HE-Meta: U2FsdGVkX1/roZsZ4GKCcZZhLvALyEHQmLPo6PKbtgtfS7stv1pjCoay2zDIINJl2qZbjN5x/Fh3bbo9tD9JOaDIFrGduOLa/ilpiE6ngkeT8IlNn6r97lYCmd2U7wu3U03vidVEj2oH3+ZU8ZYqpgsP2W7EnD34tfkwVqYCjDMLWYvUPnHkceMXc4zL4TiLz+PsvUYZGw76GJq6Jf+LVcK6lJC2NRy79p7wzeXevi0sKnrSFrbeAqciEYbX1O2aqDAZYDJV4NAdQvxpym3O/MWNFmfJtyuIP1ccKylj1hM7kz2wRpO1BSZ/xGTDfrKoe+0vYlkYlx6uupf/cTWJsZGBoNXQOE7zMotgTP4p2Z67bcHceRlcTRp4y5q9G9XPdzK2nCWfDg6yr51JN9SY326XkCyUG3TSD3flOck9BAo7bMAR7URywuYbICBLXRbX9wEROKt0WexvaHK78UTxK9U2CnXMUVmwCE0yjF0OwGmvLQcnBAkdCYly8U3ZlqGZaN4/yd4cKgDVJ0TbKtcjdrAaeUWAdfmqHS0TzIay1WK9iXWUsrdf/0gicXtgX66pdUGvZeetwPD+9oxc5v+1JZ8rAKsi73p5fUaBmfARhTxvjPYo35kh+uxmCEMmkviidUBnPxrKNoSwgERJ3IT/AAtpXG+kwHqYgoaw37gbt56uHIzHfDzzpBbbfhHX+sijGldvIYtKTQmgj11ijTnWhwH2Mr6zmm48uZPqMwck3XlRHjMq7PCjAnOvCfNRQHapf3hEIpirfOLilqTZVwOxrQpV9Viig2cA4tWDyGe2NFqofOKX007//4oNGS3xmQE2j0gQq7KmZ8q8qMWgCep66pU8aD07U509k4NIB+nJM5oj47uUpDaE+oXXvdcdnGPGO+S+gO3EQVpLyHLjrBFwpNxdjX/pkPTsE/7+qem9vLvK+BVSb5D58qDzmNuFDWouDRznXGHG7kx6E7gHOf+
 amI/xFbc
 rsyDY4UYQZ/LTDKvhRH84VO5cbTCDv8EMGHsoI3dY13RszGboALTlshslURrLfYTD4K5S5Ta3+xukG1PjXmhBeBtxE8+OD9h1izqkDesMDMxllvMgpvH4X9YCXv15qeVICmMCqBIDvFK5fwxWoINPq2khtZ1jjv022TjsbycKd3+8hZe40xe5pqBntFeJFgclhminvd9rBY5hPs98RX2DOdYUWV0ElQhdynb9o88Wf6lSsSu5fi1zkm6bl0jQDDkv1UwrwUJJqVRDlTIa+58MVuRCkNnQVBA7DH0JeuSPmZoDzAnCziLC9tCmRrTbUw9gAa/Y/y13q3lP+Soqmq5ftdA/3yrZver8bfjUGbTM/rZbv/1t41o2Dl89UsTPX+B8449JiRm1ykq0Sw40yOiaHaqnKKmvx70Y8qaQtBP/hbPp2+uVqoXegxR9HwPnFteDnT9VZpuGnNgIxpqH4A/7fj+HprjtqNj6E7qTozGBwgAZEjYW8fCFf/w/ipEo9aStMK7z7HVi3VPj+UKJheJPk4lOBLzmsfzf4l8VX3f9hrWunmHsVT/cyROkKyG1Nc2X7eVJZkvqjd8KDaykf1ykkuWOBoVU6bDjHsHoOGZVE9p2MFY2t2JMBol9vYQdChj02T5z4fzu/OKCrZ1jIsGMhbXTUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If try_to_unuse() fails before freeing any slots on a full swap
device, swapoff calls reinsert_swap_info() while the device is
still full.

add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
atomic_long_fetch_and_relaxed(), which returns the old value with
the bit still set. Comparing that value directly with si->pages
puts the full device back on the available list, so subsequent
allocations can keep trying a device with no free slots.

Mask the state bit when comparing the page count. Keep the existing
cmpxchg so that a concurrent free can still make the device available.

Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4df@linux.dev/
Cc: stable@vger.kernel.org
Acked-by: Chris Li <chrisl@kernel.org>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
---
This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
separately because it also fixes the current plist allocator. The
one-line change is the same. The commit message now describes the
swapoff error path.

The xswap v8 series also includes this fix [2].

[1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.1795439990.git.lianux.mm@gmail.com/
[2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.dev/

 mm/swapfile.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 29a53951b628..3c79ff7f53ff 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_struct *si, bool swapon)
 	 * that updater happen to be here, just skip adding.
 	 */
 	pages = si->pages;
-	if (val == pages) {
+	if ((val & SWAP_USAGE_COUNTER_MASK) == pages) {
 		/* Just like the cmpxchg in del_from_avail_list */
 		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
 					    pages | SWAP_USAGE_OFFLIST_BIT))

