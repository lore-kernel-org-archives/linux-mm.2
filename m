Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D1BE606A33B
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 12:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9yHEYrC
Received: by kanga.kvack.org (Postfix)
	id 06BB16B05B0; Tue, 22 Dec 2026 07:11:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01C2A6B05B1; Tue, 22 Dec 2026 07:11:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E4EC96B05B2; Tue, 22 Dec 2026 07:11:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C00DE6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 07:11:58 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3FBAC1A0229
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:11:58 +0000 (UTC)
X-FDA: 85571505516.26.4451520
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	by imf09.hostedemail.com (Postfix) with ESMTP id 82D6D140015
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:11:56 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K9yHEYrC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797941516;
	b=epBBWAUcJBPSOlaikf8Z3T4DS4TcVubFnCedtFCiABJDv/vESL3rQtRpXdd1sxLnCgIyqt
	EXK4Odmh2BZiFkUXjuNNt21ZxRbqj5SNgNcpElFBp6KqmQx9+ohI0hDK0p2hTxQ+9GqLZp
	SAa0rr6wVkoxhan2kubQLchxPkaIo/U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797941516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
	b=JQMseNc9A/ouglazLy4i6SJyCsGIs65fJuTG2W0LuAQqLut3ISE56EEk1AxUmL/y57LTJV
	TWQWqmzyu2sKKgYjZzRUSGrr5Jws416huQzlmR5Kmz4SKG6rCFXvk/YAoX6TEVqnTUYImt
	3CTdlAsK9DCwoP42ZOBklQ/DGqHWPkQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K9yHEYrC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of wujianyue000@gmail.com designates 209.85.210.177 as permitted sender) smtp.mailfrom=wujianyue000@gmail.com
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso504402b3a.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941515; x=1798546315; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=K9yHEYrChnOK6FOA04IvxRp2YPPEKuv9fEDY63+ar3/GS5Ao8O52p19IQ82HIYsMVL
         mnKTLGxAm7N8n7SPXUMm8LG8eDDbGCIaFoZXAIpQD7ihQd8K+BWNp4sJVFoGCrV4cGC6
         snf6qEv+mONQe9XQ1eHHb2GEE/Z/VQ9MBAHdQ8i42oBQHFHuFa99n/Q7RK58E/DZPwnD
         ek5x0w9x5LrpGwi41Yy8FWZrUu6IiRiOBuCqpavyVB7pT73Yfdgnq8DbgJQfE+lwuYoc
         6v1w9lFR+rJ87xEq3NC7n2k3HoVcN53jwDcUxJh/TYz3F9wqsfWgB5QLHlHLYuXCpMhs
         gHmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941515; x=1798546315;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OF/FizNsdzzD2WOKYdJW4MsDITzwAiJNaL0TpgyPRcI=;
        b=pxMPBlnBfMt40Wv+1Lk3Ue/q9bcwL6TcnwXL4lYbnLWTLonbGWQfTZ8zeNIM71ruaJ
         JXP0tw/83mr2hVCb+QIxR4qTre998UPcWmX9PQCGIlVl5EidFd/pc1ijJaOpNznVXCzt
         NMJpUierYiENMCP8DaUWL8khbKKhDk/LfkGuS346W1PZKkw8S3pd9IXDrF0zQqlsnM+M
         lngccuub/t9Fg5Q+YcoKePaqWHCsuu8tDnLd7HnegUOgV14sm89BNvgQLGys2LKR/e2t
         oFT7DdYU8Wq8jRUzgaMN2QomfCtpwyKrtCPSJXzMK4WsQFQ7DxbgQqan+xrUw7L0+YXL
         +yAA==
X-Forwarded-Encrypted: i=1; AL+hErGZdyjieP0TOrF5gf0MHKUY6pywqdxhab2mkTfXUj1VPucCgsiAR3hhhD7RWYf4ckAHscqJIOmF/w==@kvack.org
X-Gm-Message-State: AB4q+uEc2Vsih9G+LleHIqXpGViMRmQ/i/w9DWtiNmh4rVCZoz3f9IFl
	c6pXs5KYJ2CNHko+lMPOvIdEPrYwLZeDOPMkHP6wv/XnwbP0+gnvVmSYroW8VzjG
X-Gm-Gg: AZFdTZdGLw+9dObIsjCQdF4qdPridwA7COOiKmxFSZFjKZuta+/lfXK4z0BUaiPBLq8
	UkqRpku4OkV/NmDcNm8KsSHStV+y+7fX4XNqHh0030qWKDaoxttMS/FbF3OJjuszfwH58tB3Lqt
	SSKdMq/IEGvtwWJ8OEHpHEARk1Ewa3g2qrI32IpZYb7wEax5GIqwHmXSkcsa4teryQWL6/xTOuL
	vE5gLCDo+8kSmHHJNn6cq4us2zSXqMsnY2RZZEm1iDrSkKT+R5tGwD/ki2kFRrK1tfsXcSgalKW
	Rccha3usUluIdvsQ9oU17gyoFsu9zfVgnITdQPKzuqscz1dFDxP3Tlnfo5biN8kKbfI0MY19meS
	NGBLFWuhEVbIy96WtbK15BuwADPfgTOw6NBoLcXS2ur8x+rE9OB1MggQH3O6I4wHQIr77867egv
	7EIzmRPmPRl7Qwvp4DzGNunNMDckcszFPKkoSvwuptiHsSh3oyT4tZAoPHsQDUzJIGz35T+kUfE
	x9K8X7UF2toMB9+P5x433UdmpSZx4ryXd8zZLV/ybFq+qUqpalbrDLVlw3VEwMRvZaRMrSJht4/
	WTz+XT1t+UpoiC72VR+PmO3hXQQ2Q8fwpOwtpmSAZM2Hm76rL8tW8cf0sL3ZEF1gG0HjvpGAGEa
	JiTDDzYn5lOcbjtds7MtZ
X-Received: by 2002:a05:6a00:4f89:b0:8e3:1dbe:2bc0 with SMTP id d2e1a72fcca58-8f274c6bd15mr1662521b3a.19.1797941515170;
        Tue, 22 Dec 2026 04:11:55 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:54 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block devices for hibernation
Date: Tue, 22 Dec 2026 20:11:44 +0800
Message-ID: <20261222121146.209419-1-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 44zz3w8sqayycp4pdx4iqbhsbek7adyg
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 82D6D140015
X-HE-Tag: 1797941516-319907
X-HE-Meta: U2FsdGVkX18iD7avbg9UfNxOcD9rjXpYt/+KauuMnQ89OPATg26NKQ1yYGgDbHH7Ymz6LqrL9BGyP/WxKcO+Zf0lMTlQjpwRC1vs+pM9hCjZwhTCdgkG5xEFV2vakHYpZ8f4uGL2E0A3i4WRQILA3FEck3Ttp2TDuAAYcG1w0wmsfsjfPh+iP2vqV9e++oTVA8vkExZlFth/MktzouK4PijSbvNR9/v9SokS2E5g4Sak9UDIRIs3r4davb8QVX0KZw/qr66O/j9mAi0ZYhrnIbhB+TrnUFb29JERM76KqtHyz6TUK6eZqiAGT2Y000F+mQYBB0hXEOcSVr94NfV6BibTKDSTbqAM9uWNU31078E28inDc9AlRs/i2MHxuQBGHyF8X7w9OhxPHq5S6hEwITudp2fG6aXjjWhOKWkItCTW7XCxN+GtRmp1SEgBoaDWdN6rP/4sqEVx6iO+n7GZap5j0AEXvYbxf6rET7S/48Yn7Vp7+z21SnJ3mTR5xOLwPRdliq4MMk+Wn5/l5Io82hlWF4D2vfmvyA0OTHC6bHk34dn8KKW4Iv+zHzDhTR4Yc6EdOaOVHBMw5i8WcczF5077qmdwhbVq9TcytkLVPNhaEsm/oeJ2NDxqAxBheo+G9tjH0tb0UYRIvAhGSaQohj8lJdG0+cvx9ng+rsWfx16uHnJxHanrNaIMN3D3/XVEe0dreqllN7Zk7UjKI4IUfoLCZ0r2hhiMReWxm6PCRRABrFWF28zFKwfl9JuUGfW5KgCApD43zddWrpKPzX2VUxVVNBONfk2kDOnAx8MLACNMXeRoYh1lQ0mP8kV8V0u3yqk2WFPYh4iAAG9g17Fk9XUZ63S+iK+VedMMon7o89IL7e6wtP0TtKNDfIXZWaWBEQhLYCxI5Hh5djag3kgtSWwXHhNR27/5felbXxirNnY0Oa4IfEdHHCKaHNBCHzg3QHRbWRjTuqn6epHVUTM
 06RWxZDH
 jtwfAU4imIBulfmIn7cQUadam9a4LUlsyUslHSXYxrP35OkqN1PlQ8r2RrXZztObriG3Foy6hHf/iDC53x3W9KK6xL9pJlMbmSmr5tyq8JwJ0oEXulFOR0rACfK2dyo4T+mKDJGBoDVClpTACKfPMf/xHZQHbMrlyQ3Wq5iZwAUn2R0HyR3wudzxVqoItoekLktWkr/hySDO44B4upqXvqzyi0Boffdgec02qXMk/PX4fonkLaQ7WyAVbd+6GoADUrL0pCSGi1RgXIJ8BVuFu55B0V31VJgeA0c4B3OxFsjM/1Gm3SV1/q1xIMoVFCtlXdNhB4AQ4aK0/g0MF61z/zkLdeMkILIFYpm8Aqun9Zv4kpIbrNZPeX5e5elazzZySoqHwxdRwhJVJU921JJpezQbRTocgbyZ8cdOenG3mFepJa1EJNaiyvoRIEjg0COYBYvtAslCjMpEe3F9ob+HDT4pKVkcKQKBVbYXQwdYJFehTbaH53YCuQ0F4SdLjtx/oAeAMH0YlLjaKPIjGXMeBLAxHj5iq1uD7A7dM537VJyDCwA2vJPm5m2hKTHr77t9B+EhjTpw2Nk5Z1lVCET8D/mZ47lvyNTYsG7LMA1eooPdZnhks42ynPb9FXv02H0lmOwW2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC series prevents hibernation from selecting non-persistent
block devices such as zram and brd as the hibernation image target. It
is based on akpm/mm-new (14b95caa9960).

Currently, find_first_swap() and __find_hibernation_swap_type() accept
any active swap area with a non-NULL sis->bdev. If a RAM-backed block
device such as zram is active before a persistent swap device (or is the
only active swap device), hibernation writes the snapshot image into
RAM. The write can fail under memory pressure, or finish and lose the
image after power off.

- Patch 1 adds BLK_FEAT_NON_PERSISTENT and bdev_non_persistent() in the
  block layer, inherits it across stacked devices, and sets it on zram,
  brd, and null_blk.
- Patch 2 skips bdev_non_persistent() swap areas in find_first_swap()
  and __find_hibernation_swap_type(). Active zram swap devices remain
  usable as normal swap while hibernation targets a persistent swap
  device.

Tested in QEMU with zram, brd, and virtio-blk (/dev/vda):
- zram only: automatic test_resume and SNAPSHOT_SET_SWAP_AREA both fail
  cleanly with -ENODEV.
- zram before /dev/vda: automatic test_resume skips zram0 (zram0 mm_stat
  unchanged) and writes/restores the image on /dev/vda.
- zram before /dev/vda: SNAPSHOT_SET_SWAP_AREA on /dev/vda succeeds.
- brd (/dev/ram0) only: automatic test_resume fails cleanly with
  -ENODEV.

Feedback is especially welcome on:
1. Whether BLK_FEAT_NON_PERSISTENT is the right block-layer abstraction
   for devices that lose data across power loss.
2. Whether explicit resume=/SNAPSHOT_SET_SWAP_AREA selection should also
   reject non-persistent devices, or only automatic find_first_swap()
   should skip them (e.g., for test_resume).

Jianyue Wu (2):
  block: add BLK_FEAT_NON_PERSISTENT feature flag
  mm/swap: skip non-persistent block devices for hibernation

 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 mm/swapfile.c                 |  6 ++++--
 5 files changed, 18 insertions(+), 5 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.43.0


