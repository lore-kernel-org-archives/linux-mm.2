Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4602B606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIX1Hp9O
Received: by kanga.kvack.org (Postfix)
	id 5C8B06B061C; Tue,  1 Dec 2026 22:15:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5793F6B062A; Tue,  1 Dec 2026 22:15:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 467FA6B062C; Tue,  1 Dec 2026 22:15:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1734E6B061C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:15:41 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 911F7A749C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:15:40 +0000 (UTC)
X-FDA: 85497578040.22.A9B18B3
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf14.hostedemail.com (Postfix) with ESMTP id CAA11100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:15:38 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YIX1Hp9O;
	spf=pass (imf14.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796181338;
	b=3KXEVRTMIx87mXe1w0hoKa96GLMH6BV0HPbSZAIPQWPVDsGs+b1nD7Xe6ZHvQuqATDRn38
	r1ZIMuY+ovG273siUIgSU5itvH+Q6Fmiy4GbzO57OfgYaFD/dLLJd7EgSOHd5U+58vE8T5
	Y+eaW/8IE5UY6OhlfX7APHvbIVQlp7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796181338;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
	b=vOHIfUqVkREvHtCUksdxte3EGmXJLuMURJQPBhXzdRZuua9Vq5GQW47hjqMgKukf3WxyAP
	RzoOdfdj2gZXnMPqgXSvHGKCEUTe6FWfp3joxVQcOHZa/zsys2UlLG3UPO1qf8SVLoUgj5
	k1PeYR6CZx/oL9kURgWcgLgyLK2EABg=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YIX1Hp9O;
	spf=pass (imf14.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4aa5833c263so11963683f8f.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181337; x=1796786137; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=YIX1Hp9OYRPeZfJvqWKwRZRePuDqCFm1untx3gITTFql8Z9jHhJnmxzsvvcRYFuVCG
         2RuFGvc9pFiE5M3tlFP9tA2peuxBy2WGrDgxKSTNNCpyCIxxIXlqoikf9xpKM6zuzCot
         fgihUOKqnHyq/aZbKjV5PufpV6VBL1DasNJsXzcYjexXQE611nAbvCFW15wT6O6lBfna
         6U902YKqwROmxUlql9asER4BAiWhD5szUizFYlC0OVxi2I8T/iQ8hSukPRZ13DQvbph8
         o+SHOXi0fazCO4+G81D5d64ly6fmnx+N6SipPJYlC0FREig5xsJ11TFs2bEBNB9jK5gi
         mz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181337; x=1796786137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kGi0BXqiXtzeJkySPvyRoBCp6pSyJjx7itfRCAdRoBs=;
        b=ot6hQHocgbD/Hu9klfTBCiyhYgwbEd9lRyA8zI27G/MoewDDctlM/xnpHEKDhtP42F
         UknJ1wsVSNxPYwcQzKiwOD4foInlqSEwHcDyuZxfl3VVPpu4zgXw1Th5jeNK1I7I103c
         6tpZ0FTZZ27IiAqJpqK6Hyfd3YFhAUMj+CZbIkOW/UhLupgkDf9qMlnivC+YouOfaNPJ
         rnxH5171HppNEiX0A6XTE3EdA5bTnKO2oIiOW3tE9YabAmc1+tn+Sq9C1N7uycX4InMH
         SDL/7L8HhPDr4qIHKbmmJA/KCIY9lRhPgEYWl6Aa6l+7ZHbTIxxbb9hJT5UdzKXzOt9N
         vcwg==
X-Forwarded-Encrypted: i=1; AL+hErE3z6o3zS/PkGWTzyONeUPqNX/NjONk3DkbdhPKENbdchGzKld/i7olrPZnYAtccQ290kqrJgU4Lw==@kvack.org
X-Gm-Message-State: APuU4Z9bCB2HHqz6KCUYGbpft3GFZ37HYHx8F05kg1xRGOA4sv/g55+E
	NZwMZ+xdSZmq86h/asZcliBAVPF8JlbU3se6HLWshd+vizDs+eul5A1Y
X-Gm-Gg: AZFdTZcJmdomgO4yfQAzZJbH/MgLGo4K5+ZPUwAaswcquCc4Rb/8nV3HN6/UE01yAXv
	q0VKSGbD7KYPC970u5FBryP0bCpsiL0uf6TWg5WShfK6rUQrwGLJmnN9f2SaUlmMMob/9dSUHEn
	95V60HWtmNm8zM0W5xHJiI/wgDCiwefAw3ozoVHYmapniXZc8LkpPsHI+KBAghjAb84jfYf4V7O
	9JXLjZXFJ212mpf+hunlKvv84AWFz6OOE0MV1yZWJwnJCo8jDBbrbXnbPOvVAnY/yaev6Sfla+I
	u2H7OSiy3sT0l//HQyOC2BnAmLf/OJ2mQvrNGrc3cBEZwNEtCM1hTPEYrek7ENFAqNA+CcEqvKj
	dnDebGD2z+YB2hQN6pWid9iYpKdngWR57jn+C/Mm/Qa3aWMRk4nxOSGCnbUrfyK4X+cUT6asiOk
	iiAARTrxxg74+Dx7+iJc9HphI5mlqhMc2SYN4fyIMQGL3P2gvZjvGf0BtkDGb0AAY/xZ7f3mq53
	VPJecrVpFiFSmFRPfJuALY5R3dHYs8wwqJhLLZN0d2aiP9lB5haKRFStribiM/1P6Ld3zDJqNpP
	LXkbDNLAByDQ1/3xGbRqEO0k7f/Fwr/1R76mZw==
X-Received: by 2002:a5d:5888:0:b0:48e:4300:c70e with SMTP id ffacd0b85a97d-4abb46bc414mr72657462f8f.46.1796181337234;
        Tue, 01 Dec 2026 19:15:37 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:35 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	ceph-devel@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-afs@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-btrfs@vger.kernel.org,
	linux-erofs@lists.ozlabs.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-nfs@vger.kernel.org
Subject: [RFC PATCH v2 00/22] fs: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:15:03 +0000
Message-ID: <20261202031533.1665444-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: CAA11100010
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: xan1ye1tpossoxr4pydwdk97g96edd8y
X-HE-Tag: 1796181338-870479
X-HE-Meta: U2FsdGVkX199fJjuyayLav2EwGxtN9nr3u6Lw6ZBek4feYUM1q7yLUpv5hiasII8odsyhZpJnS5DLKmWJ2lZXM+GF/ZoD15BJI/wbzIrnOoz3hohH9/FV6TPOieyYLtjMSPOpQ6zBvmcwXfa/YX12rDl0+oznruU5SKrjsRc5xETexzYBalrbvMIx0G1OUKURM64DeMWixxHLzV7qndA7pC7UcSmThd5J1PBmu5fJxDlOGJ7bF5m0Y3UCdwDQTEf9fqhkF5i8kV2Ww9+gsNsXIMeGiVB+aQyH4Ut3In+cUDF3YG6XUuXzMvVkB5iwEHSkBa2lx3/EjRlS4n0FNrsv4RrTIXXdxiUQHk0RQfkExJWnVUSmRFprnamXMOJ2FWTGdxKJ5MxEyxlE+JeNVMcNGQuPrtbuvNonkRLZjm0+M5fGxw7wpPyRxmDiEdUAT8fzA9/oTtR3BIv3rmK/ljiV3xemCNr+EDiemgZac1V7sMj1YFtZovWW0SKCIE0QTralRgtX0Jubfwk7xtooQZTJZqySJChH2cEXmpIKCRqeUUlmaC+S2kP/8DIJahWYy/JuFkprNS2qahwe4Gj3jJiOltfTjzsu8jNsd9YgFnKeIq6hDfX7JGgNKja2UxHYiwXhE5K4fMHwx6Iv8KTQQNPVyF3RnBdpghZOdQUdk54W+shHKT7q8bASqhty0pFfttfB83o7x5P7NlIYJ50icFA5m6ZeUL+wjjlybuXg0vqAWA1Tj92YWsmZjCwIM9LsOey6U6ECm7Ph7D4goCqentM0Eb4IMrUfx9qYg9LkIATKwozSIFKLBQkyfL34wha84/eV52+jX930tRXbhOZP8jXGUgJapo9b2BZXUdtSpavPKXBS2yOxij4zTji+U+UHMBgWkXs/Sal85s4VaiGJztcjnu9WWMSOE2cD67X6TNYCJajJCnHAit5DEcgtWeckLqxCq0awvsX4gnfhGr/rS9
 Sl3+oUA1
 hwRcBlytrJG0TyQldATHfCmqq1mAJNAcVoPhQLL07t2mZGDyZ6d+CcCr2gLQbt9iUwIq5ZVG6LFwjpu/zoMMaF+mbme57/q/loYYpJVZpP56EuIzeuNMPYpbo0/5WZIQMapwyRl2Hzc87/jWmixTgTL9PN18Ka2x9P2jVHGE+n/lZkG0I+MLbt5hkbzz4tpTTNqbBeFU+rfpeFseMy+4ekXFbcNl2IxUvo5pMUBR/bD/RuexQZS8StbtZlqTXR839x2Hh8GFejqqAtwzAFx+cNTqb7136Ki7VzkylsaJuoZpU8wLyVa893OJtkkjbpXt7qM7nGRamrCbxLW3ZB+SuglwodOgj4j/G7qUEm3XABmriJPedh3p3M/Nv9cYMXzxpZDuMUYMOiyWyfXxJypMZx43VLvp111LlkRkD6u/Dsae4wF0+AP4s3BQgdY3STbIrYZFrA/x+W19B3DhacGnyJx/fhUaoTGvv9XZbOz/YJjr/2Eg2Bu6acY1DXJy9U0I1u7UM9jS9yV/nPJyW0ESvOtlzh7jB/v5zAWTH+OzU63GiOVb1UxheAPXQqnnydAc5af5npHr7Q6lDAFhgDlzBm/SPy0Q3ZvZTx1Aszx9JwdZUc/9DWsSbQF1/WsinP6IkyxlesoB/DtkhUD1sIOA98YYEA/+jWcI4cygi+3TyxdatlCzE+OByRqaEI/BY9H0AOmcc62Wpq20sK6r0zyV4qOUYI6sSYHL75glq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

This series is part of the boot-time page size selection work for arm64,
posted as RFC [1]. With CONFIG_ARM64_BOOT_TIME_PAGE_SIZE=y, PAGE_SIZE,
PAGE_SHIFT and PAGE_MASK are variables chosen at boot with arm64.pagesize=,
so code that needs a compile-time constant (array sizes, struct layouts,
static initialisers, BUILD_BUG_ON(), case labels, #if) has to use the new
PAGE_SIZE_MIN/PAGE_SIZE_MAX limits or a run-time value instead. For fixed
page sizes both limits equal PAGE_SIZE, so behaviour should not change.

The patches here convert filesystems. They apply on top of the core series
[1], whose patch 1 adds PAGE_SIZE_MIN/MAX, and are otherwise independent
of each other. Patches authored by Ryan Roberts come from his v1 [2],
updated for v7.4-rc5. The full tree is at:
  https://github.com/ericcurtin/linux/tree/boot-time-page-size-v2

Testing: allmodconfig with the option enabled builds cleanly on arm64
with all of these applied, and the defconfig kernel boots to userspace
with 4K, 16K and 64K pages under QEMU/KVM (details in [1]). The code in
this series is not otherwise exercised on hardware.

Tool use: these conversions were prepared with an LLM coding assistant
(opencode with Claude Sonnet), driven by build errors and followed by an
automated review pass. I have not hand-audited every patch, so please
review with that in mind and tell me where you would prefer a different
approach for your subsystem.

[1] https://lore.kernel.org/all/20261201015240.1017259-1-ericcurtin17@gmail.com/
[2] https://lore.kernel.org/all/20241014105514.3206191-1-ryan.roberts@arm.com/

Eric Curtin (17):
  smb: client: Use PAGE_SIZE_MIN in the lock element build checks
  fs/resctrl: Define the kernfs_ops as page-size variables
  ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
  ntfs3: Use MAX_BUF_PER_PAGE_SIZE_MAX for struct ntfs_buffers
  ntfs: Use PAGE_SIZE_MIN in NTFS_WOF_MAX_PAGES
  nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
  jfs: Use PAGE_SIZE_MAX to size the metapage anchor arrays
  isofs: Use PAGE_SIZE_MAX for zisofs_sink_page
  ext4: Use PAGE_SIZE_MAX for the inline KUnit test data buffer
  ext2: Test PAGE_SIZE at run time in the rec_len conversions
  erofs: Make the decompressor bounce buffers flexible arrays
  ecryptfs: Resolve the PAGE_SIZE cache sizes at cache creation time
  dlm: Use PAGE_SIZE_MIN in the lowcomms buffer size build check
  cramfs: Allocate the read buffers at init time
  ceph: Use PAGE_SHIFT_MIN in the ceph_fscrypt_blocks() build check
  btrfs: Use PAGE_SIZE_MAX in a static_assert and min_t() for PAGE_SHIFT
  afs: Use PAGE_SIZE_MAX to size struct afs_xdr_dir_page

Ryan Roberts (5):
  fuse: Check CUSE and ioctl buffer sizes against PAGE_SIZE_MIN
  btrfs: Use PAGE_SIZE_MAX and PAGE_SIZE_MIN for compile-time checks
  NFSv4: Use PAGE_SIZE_MIN to size ACL and xattr page arrays
  coredump: Use PAGE_SIZE_MIN for the zero-fill buffer
  fat: Use MAX_BUF_PER_PAGE_SIZE_MAX to size buffer_head arrays


