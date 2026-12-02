Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6CAE9606A6BE
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xe8pavli
Received: by kanga.kvack.org (Postfix)
	id 704276B05FB; Tue,  1 Dec 2026 22:16:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DB666B0630; Tue,  1 Dec 2026 22:16:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 619676B0631; Tue,  1 Dec 2026 22:16:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3AF4A6B05FB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:16:53 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C1804C01A9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:16:52 +0000 (UTC)
X-FDA: 85497581064.13.977C414
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1281840009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:16:50 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xe8pavli;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796181411;
	b=izzlenzPLK43W8mS0ooSwbgXMAR+RUQeSU+wOOOv6AqIaHueGbujP17IM9+/ZXef6QrvPo
	wb0+d0m75NQ404h/kevkO8w4+nKVR9M6R6cjUDD2fladDdXNa7qPSvfCEFHZfS0BUTqmKS
	6tiGLwy9ga5vC605f4YIwEpR+r3ftzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796181411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
	b=0hfE62TsL5/KllyLydEKU1gtLkrRdLqG+AX4eyklwIBgMK7vX+soqRL86iXz6HsD79cIAv
	2M9wZduUq9bpsokzWdmHLV6PzBWxPzLvqA2bWOmao5X22aenfB3nKQIzgWrSPng68FqhbK
	TJuSqni2MDOw8tZI5fFt/O+aWVh6Ous=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xe8pavli;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so94050765e9.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181410; x=1796786210; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=xe8pavlihK3enmmav67pHneB4lLKxavOXDs2/I9i2PrXm62ruax/gBIS3JU/cPh0Cu
         DMoD0Fx2o5vOxT0RMgHI4BwsBuWx6/D0QUopnLpbAgw+5LPIWo9V4A+Q1LPUJsb+6SKF
         lDPF2rITGNjiyN4BFoo+pYufKvQY9IgOOKIWWfqReOcxhr/OIM1d3yN3xHNs8f16I3pa
         Qvd0BHgQpGrXSTkkPGoxreoYZJRLeX6MimAo9q2PCoZXo4+w+u+I62KmESSmlcQSltVl
         fNhihJoxi234TALdcnjXdivMCk4Ijby6HzgUmXJr0qMo0qldMwy4zsCHlgvQa17Odc2n
         7YCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181410; x=1796786210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anbj8MIubAtaiBl0sEyXuUkhPEE+I0s4nxPUThhwesI=;
        b=cvhSvRJb2/CndF7aWq+tAec/CAgyNEBmAjm07ZiNbd+3uoLdm+wbgYKd4lth9UcxPl
         65z3FM1XY4uX45qPiXF9OrvJCsPZqeBNiZNgdDrc84og3BbEFcppEylCEymMJC1K0DoN
         /Vcr9HHBdcO+9C1yzl1CPrf6fXQ9uTsKj7f+Uw1Cbo8Vxh9gx3JDYi+XRDTFj3AI0g5w
         DUashTPME0rAuQiccOfOs/nVfDTsmFCWwS9i5JmO1aAp6/aNPHSKasiECHDEwCsHa1PE
         TJuRSbDo74SKXBAt/J5zzQNrhnJSbkathdJfXpC3A2XHgFNyuHwHkd0uVf/yBUAbNDof
         IRig==
X-Forwarded-Encrypted: i=1; AL+hErE8fcQgCPs4J81CD3D5DsIkKscXgEa0RbEezcV7AM/dJSlomi4aaE0OiL0fIU1jp8LZdH5F67C9TQ==@kvack.org
X-Gm-Message-State: APuU4Z/+51mPzVmIp+iJb+56pqFFd72gbdC3UoRVY6GAuCMYYC09Vnox
	T2IIJ+KggN0/r+Y/aJzFqlY2FCU3/S27h8WM1Q/zPQPunP4nc0naoWsf
X-Gm-Gg: AZFdTZd9Un+i+Xg9kP7ZncI61iYmQGU8ZntvSZ45Lum7Fwo2Oe1s7p1d05dFTrtYa+r
	seb0noNPr/dCMpL+g1OAHcW+MNWTEIHtJ7jHAbLM/maSZuQTbmWCqAfq+czjX6DYR7fEDJ7Q9gp
	vNvhjeJ5fwjcgWwWn0g/GzXymdxrFlsZiakQ61uXSILb+dKFTAR7pj9PpvLa/k1ANI1nFkzqLiv
	tbUsqT+mbAjTWff8ojsEpUDrcIkKDcoh9rhVNbv3NVx5d+om2oDXdVnTwsJZwCraHdxZTsUs8ep
	zmGrdDIv3N5jkZ/wfsX3Pi3dSEBR7hnSBKkqYzPPvhCmIbZy8hIR/436zUOV9kQypZTB+9VrMt4
	EZfcImeJ0DlOl4UuU0UruZvKBOSLKAMuZoYFp9IDJcFspuBasWd/4WIdGxkypX0EmBK570a1DA2
	k4mGswBTAqLQq+tJ512M/O3nUbeWRK+3EsWkcfdizlbI1j9OUOdwlScZGV12ZB3tkEXCXVZkR/2
	2q75BjrEGSQIzF/gbOYn8qkiRDA/JT2FDwrV6DOhOguznUi2XGKXQHjH/SdQmtdotnIRD9QOKlp
	9/hEVvoPZ0I/jAvFksCP/hMSkT9ShcQPedmLYQ==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr629318895e9.14.1796181409549;
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:16:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	cgroups@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-block@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	linux-mm@kvack.org,
	linux-mtd@lists.infradead.org,
	nvdimm@lists.linux.dev,
	v9fs@lists.linux.dev,
	virtualization@lists.linux.dev
Subject: [RFC PATCH v2 00/13] block/storage: Prepare for boot-time page size selection on arm64
Date: Wed,  2 Dec 2026 03:16:21 +0000
Message-ID: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xxpspchazzh7qjq8hk9ggo1bnkac5d9h
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 1281840009
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796181410-670632
X-HE-Meta: U2FsdGVkX19/lwiyiIh/qSHFub3LGQC2riw0QKawx67tlSx4b6LwLptXpe4pd1U4Man14cDbjjHQGbtKmhToPuLNaR4fJfRvZhJxiIkBaP4vAg+8jnOUXK7vS+1c1IflKFQb7YcS9hCRmTWnsvaBZaTO9Flw/QnnwUEQhKXIsGet0TpxeSC2njOZ0e0xwY/JTqfz+3UhWc1BklFG+IXPxYV+4JxPj977++VOJNSLTnuOyczGIp67VqEX/oIZsguBwmIVHeI92AB48Le/DSwq7D/cWEc3ySeWPu5yJcUv2YLnOL8Jpk6M3ThjslgpIkPA03MzzGqH0gCh4VYqrtRNOZH9NU0CXeuo618AmEnFtCo4k4r3uQAXu5a9l3Y5eLMe65HDmEA9gIshDROQRBbk9i16mda01rfX65m9Q01FAoKc2g8xztVIAQB7xPafOFnOtZG+37WbDIFVVNLa+ptDwIjdeHNXPKlm3H3U1CkokDsTn2E2mdLM+WezvfuZTCeZ5sWGGitRaYCF2MW4e3ryqy65zjO1vD11AkiDq0qq6w1wRa45mRpvBoqNkkRSMbaQM9JxbVhLkkSICKeesl6HGxwvXQGVVpS3y6xM3xK24D5CzuyoT+yjNnT84ZAZF7tN0JGRigKlG/Dw48P5pFY/AJinIdWp9NqsH6fsu3AE3DwhEiJidtrT6m9EzGGF6PiGnjxnx/AavO1iOX/L+RPcl+2Mn8tACMUO8p/WGNAQ/s8GOjntUgrl7aZCHobK6t981jKH8zScxZPu5ykkP7jMbKJOnH8mv8h+cQnmuDpdOx70E9vnm+yGFrXOD3hI8dIyVHPN8Ej3fnLzWD3zSkrRxZp37pMs6Iw94eN79AVh3FWzJ7Vwgufss09ewkF6hV4xoOSkbmMZwnU0dZ9YencYou4gGHH8mesl8751AzXjQnNWSDtHpc93wK4KIX5Ys7Y29qIX/sqArhnNh/f2WGu
 LVjkqkA3
 5+odY6AlayrzUHdq4q17YSpKhGHtPQeR8zxWMAaiy0gABbKngW87qd46hwOGBZwn4l/8t3uSn15udM2kxu7K+SJyipvEuitD7pSuo4foSPRDOWeLmZvnfe+qlOuov9HH0496tk3DgvLELrTNtQv7Ga4LoHA5tiXgmP9j2Car5yDoeIKNvD/plHm1nACiJtVwXJIMITncGCkjcg0bmFlCEjPj3cNODbtHkZ2ozrGJjdGH+4GK/YlLmIlEWyywKmCN0nYDNB1vi43pXkeAi68LU1uxBpSOa2muDolBtQqykalz2Kq+Zupod2cbM/uH3330bdgaKd9832mueIVYrHTzvPSKPqT5A63OIRBO1w3bqHxhMhk5gpZLoTBIHSSMMj7fPAA51it6qWNf3fqbPE2ieGsRr7JGHaJek6+vRMxQAN3peHQXcqvq6Jwjbj3r/yqNl6LzPETFj6SD9nd1n7wE8mw0y1y6AkddPNLn1RjUkl73V8sHCCSXn53e8rtpHv1q6zC1v9ZtRmaeIsvatbuP50ASMTFPjIBDfWl+9xLCWLlarvKLBYKSjm1XkuaDyR1YMQmfQdCukS2WNrqRyigRTqQbRj0oNxBVy8A2K9sqafO6pyQ5QMGlYAfFwuRc2M57MDg7ys7S3aHj/esde12teQPR/7p9G65+scMUOXrs+BTQpL+826xMfjEyEzIwVCND/b8cq1qPWGj5XIOf38xsezYI7en0koScPSAzy+7Mvx9NauLs=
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

The patches here convert block, MD, NVMe, SCSI, ATA, MTD and MMC code. They apply on top of the core series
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

Eric Curtin (8):
  scsi: core: Add dma_boundary_page for page-size DMA boundaries
  mtd: mtdswap: Initialise mtdswap_ops with a page size variable
  mmc: mmc_test: Allocate the scratch buffer with the test buffer
  md: Remove compile-time PAGE_SIZE use in md, dm and bcache
  zram: Remove PAGE_SIZE use in preprocessor conditionals
  xen/blkback: Size indirect_pages for the largest page size
  null_blk: Size the nullb_page bitmap for PAGE_SIZE_MAX
  drbd: Use PAGE_SHIFT_MIN in preprocessor checks

Ryan Roberts (5):
  nvme: Check the DSM range buffer against PAGE_SIZE_MIN
  dm: Initialise swap_bios from the runtime PAGE_SIZE
  virtio: Handle boot-time PAGE_SIZE in balloon, blk and 9p transport
  ata: sata_sil24: Use flexible arrays for the command block SGEs
  mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required


