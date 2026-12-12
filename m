Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47DAA606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=adt5MBEg
Received: by kanga.kvack.org (Postfix)
	id 5AB7B6B05B1; Sat, 12 Dec 2026 06:14:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 534226B05BA; Sat, 12 Dec 2026 06:14:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D76B6B05BB; Sat, 12 Dec 2026 06:14:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BDBF26B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:14:40 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C4602160C26
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:14:39 +0000 (UTC)
X-FDA: 85535073078.13.B28F063
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9FDB0100007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:14:37 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=adt5MBEg;
	spf=pass (imf05.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797074078;
	b=pVF0OoEC+NOlWTx7S4a8BUz+sti+zOSvxZ5hF71xxsgsl6IhZHwNsi59a+ggxN8vXfJDwb
	R7Nu257Mqi3v6Ft/Il1YkFlHy5m5OyDXHeZ717Addk0EFt8sK1HZ6fXQmQvPHdiz6zCDEN
	KeyVc8yPKs+l+1jt0Y3KFhH/QuBA6ik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797074078;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=xSIF7v3Q6U31guIzgDFo6KQVZWXKkt7twleLyEgyezk=;
	b=sBIAdoZEq70yuxM7tcy4i9hR3KSL7LKMtd3eYhYkyzW6v0GJYhfygZ1eX4W95oi2FxwrRu
	3d1FhEShCgn90EbJJ0LQM4dFQ758LuP4od8rwygXsw+8rnT+yAxpKb0J+tONzSpAFZE7uY
	0pxFmpB5BuiO1MLQu5cK2A34ETpEXRI=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=adt5MBEg;
	spf=pass (imf05.hostedemail.com: domain of "prvs=799d46db1=graf@amazon.de" designates 44.246.1.125 as permitted sender) smtp.mailfrom="prvs=799d46db1=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074077; x=1828610077;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xSIF7v3Q6U31guIzgDFo6KQVZWXKkt7twleLyEgyezk=;
  b=adt5MBEga9sMulccFTu2StcaKKZh1RYoX2QKVsBAanr/cIE7u1L8JqZY
   TBuyA+rnaQEbGY7jnzMyGnYch6oHHlOjr5gGjP1AyB5tTjOP2VFSywdrk
   /RbO5xoeVI/gb3SpbRX3//49Yl4UBCLaLksHIfbooi9TuSTvD+4DALdrJ
   lofL2DJVweJ6tIIvHS5LR4y5kCkphFe3e6Z8j54dDC2mm5yH1vyrlu5Uv
   5l3AlJBq8eMzP1CUX2WGHlESy4RxR3ERa+EY/H4/ZHwzPfm4UcjllbxSH
   RmnG+HwB5x+ADjJ6wPy6ppTzi/St2gBT+uvb2wDRsaNEVRjQ5yWXpoM4x
   Q==;
X-CSE-ConnectionGUID: djIfbudpR2e9kyKVeBZMog==
X-CSE-MsgGUID: ZNwdyoRBQR2C2/seBl4bHQ==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36726033"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:14:34 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:11890]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 634b656b-1103-44db-ba31-9d4c321d0f02; Sat, 12 Dec 2026 11:14:33 +0000 (UTC)
X-Farcaster-Flow-ID: 634b656b-1103-44db-ba31-9d4c321d0f02
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:14:33 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:14:29 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 00/23] nitro_enclaves: Fix enclave release, command retries and the CPU pool
Date: Sat, 12 Dec 2026 11:13:50 +0000
Message-ID: <cover.1797062400.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: nh7mq36qsd857hx5xiycuoee6oa5nb68
X-Rspam-User:
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 9FDB0100007
X-Rspamd-Server: rspam01
X-HE-Tag: 1797074077-31359
X-HE-Meta: U2FsdGVkX19n6aikUx0+4DCHX0CrsUv+Sayu67gkUzpsmuUfBMxUvxGqN3aNqJjWVI3klN8BH4kBJRmkHgEwH7UwJbH+R5RGQSaNLDw4UWKGUw8PDA6jXwG75vBCX4NEDChPItv7cXaofQSC+8eGDmtHRTOWyCyvNqaqk1aDPWDs9oKiJCOD3xYaY4BRwh5wATGXOD1+BqB15v0ihR+KnsKASa539CFmt89PSVOmgClGWIcLbGMFH10uT6wya71eJ711wSM6hXc+YPERxKEo3nQJaW9CJXwSwnZd2MB/hOhm83cu7H2iP/eRjLKsv4ZI3ywmUHMJwf1h5uVgqImVpAc62E5cHb3pQLJsNVa3kODBJsGCe9lOH3l6z/QFgLUBLRzOeNF2deNGDtt/sAuQAH+ViJSjDYX/FumHn6vh6Vt4snHi8wYEhjAbtck9tS/jVMGAkGJX2OFGUz1vH4aqGlAR9Olqp5vz8mmUC9Hbagj/SLQCRFDsEV2GwWWvAIyuDNpSfvqtD12UwBSeuOMzI/OLS/p95qQQSFA0VpYLLxF5/SdiJWHqESAFOfe3eEObQPQxs+oJME1Ae7tAW3iygTLr+sSM0FYo3PIxKq1zY+JKL6pSEnH1Tqm4XYQBdRYAIofrneATM8KOKyDEekcFA68jgYkv84s+LmqEoL78luk0MeUBwdPQ/xKB4Ider7udq29hN282f7yGDacxCLkmXCIdSANmwKfXzXLle9rPjhRWv0z6TMspT/l78/xoCM+/bSHtIkN7f4UcUdOZgn5gBMu66yEq+/sCkVhRLxcW0vpsS84pfPAGj5iiryi1wDE6NBpdFI6e8nuMgRsjPrRqP3qH4d9Wsg3/WDTanGl+jBgOsvnW9N4LSgUKKd2VtWgjF82DJwnvPWxxsLoPwKNpkAIG2SsWdneUjy+xARHmXeU7DCrGA22xn+wPEdGjnkRskAcKGlIU3rQLy9097b6
 rdqgbc4F
 +YrYd892JxOqxDwqXvsXjwQv8lp8d028ZExVtVssajKNdV6Cd28CcWdiYIX3Ao0+uB8aPzwBQXcmq6VQ7IzWr5kdv0iE1cQWHqkOpJhd7Qpud26C7uagYqtX6oB8Pj74c1nfFhu0qok/4991FZenUQDiSEIMGWqgFPphCj+KezbZ8WTaFkYBBLe6ic5SLAYpn3zAvtHc7aEfnSh9ppWPsYu6KHJEYr3aT2wL7MzUJYny87d/zG0+KfUQbIqWFWrDk90Zh/+bbs8yQc2nPtuyQOuhidD3sO8xiMzfGznIjhf+YoP040oJ+ogCIa6XWi+fAsEDDXgHi9im0H1PqbtCa1lc2Kq0cbdhc+OHZ7ZcS0hKG09JYAU9o4iwzelDTe5kzIUUan7LogH/egtzAsYdrhKdNs7Sqnd4WbK3ZTsPWXykbyRFtg7ot3rCb+tdc2f8XIRjl6Ng8XZpx+0aM85m1AUHcZh9gQIr1mhLuLFSZoxkd/9/1pEM4DRrfn4yBntQsL6bIlsjJuqtH+zU9ATWxHGKZ1HqmjC8PImZF4Kp+x1El7qKJjve/20Jv0nXLOsirYJENkCMH6tyWTqSb/K5//WUI/6pl/KDfeARFZZwSpiBI5sVG/VDKnBbixfhtYk+MymVZS/AhYzUofjJ9/tfwgrIiPj/srsyV/jdou+XEG7YQ5hmMM0hsEAdA6XLYe25qpZS+ow5EpEC9oZjUAvGemTQ5ChWpFEwcLzCj75U/glpWBA2DmLs8zAGZWCdHl9hM7WtjkGLCvTzhD7Vq5v9vuUn4cPfODCVZg4kLJdMPC0Lk/iRFe1GxyWZoxMbp8vAdj7jIPNFsq0BiSbIDdWkmacW7gJFLgEi/mc1EkPo/vLIpvVLy54I5Afk6RM3ToJqwm7qUIDnf9r+5CJQH/o+Y3pbrMN8F0zQwDPJZa1/dta1hIW54DETWsIWCO/vmN+GJwlla+QaipcBm/6U=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While working with AI on the nitro_enclaves driver, it stumbled over a few
issues in the code. None of them are out of the ordinary, but they all fix
legit corner cases that are better to have fixed upstream.

While at it, I also realized that the MAINTAINERS file is outdated.
Alexandru Ciobotaru no longer works on Nitro Enclaves. I'm taking over
the maintainer role instead.

Alex

Changes in v3:

  - Rebase onto v7.4-rc6
  - Wait idle, not uninterruptibly, where a release, a slot free or an
    unbind waits behind another slot free (Sashiko)
  - Charge the region tracking arrays to the caller's memory cgroup and
    size them by the regions the slot can still take

v2: https://lore.kernel.org/r/cover.1794820000.git.graf@amazon.com

Changes in v2:

  - Rebase onto v7.4-rc4+
  - Move the MAINTAINERS update to the front
  - New patch "nitro_enclaves: Request write access to enclave memory regions"
    to require write permission when pinning an enclave's memory
  - New patch "nitro_enclaves: Online and offline pool CPUs with no pool lock held"
    so that no driver lock is held across CPU hotplug (Sashiko)
  - New patch "nitro_enclaves: Free the CPU pool when driver registration fails"
    so that a failed module init does not leave the pool CPUs offline (Sashiko)
  - New patch "nitro_enclaves: Free the CPU pool that ne_exit() does not see"
    for a module load that fails or an rmmod that races a ne_cpus write
  - Add the Fixes: tag on the interrupt setup reorder (Sashiko)
  - Clear a rejected boot-time ne_cpus value (Sashiko)
  - Refuse a CPU list that does not fit the parameter buffer

v1: https://lore.kernel.org/r/cover.1794300000.git.graf@amazon.com

Alexander Graf (23):
  MAINTAINERS: Take over the Nitro Enclaves driver
  nitro_enclaves: Release the reference on a rejected region page
  nitro_enclaves: Request write access to enclave memory regions
  nitro_enclaves: Split freeing the slot from freeing the enclave
  nitro_enclaves: Ignore the reply of a failed slot info command
  nitro_enclaves: Retry a command the device asks us to retry
  nitro_enclaves: Stop sending commands to a broken device
  nitro_enclaves: Set up the device state before requesting its
    interrupts
  nitro_enclaves: Online and offline pool CPUs with no pool lock held
  nitro_enclaves: Wait for file operations before unbinding the PCI
    device
  nitro_enclaves: Let the region tracking arrays fall back to vmalloc
  nitro_enclaves: Do not return enclave threads to a replaced CPU pool
  nitro_enclaves: Do not report a torn down CPU pool as set
  nitro_enclaves: Keep the CPU pool when the new CPU list does not parse
  nitro_enclaves: Put the CPU pool back when the new CPU list is refused
  nitro_enclaves: Initialise the CPU pool mutex statically
  nitro_enclaves: Free the CPU pool when driver registration fails
  nitro_enclaves: Free the CPU pool that ne_exit() does not see
  nitro_enclaves: Build the boot-time CPU pool once the CPUs are online
  nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
  nitro_enclaves: Let 32-bit processes use the ioctl interface
  nitro_enclaves: Index CPU pool cores by sibling mask
  nitro_enclaves: Time the wait for the device to turn off by the clock

 MAINTAINERS                               |   2 +-
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 837 ++++++++++++++++------
 drivers/virt/nitro_enclaves/ne_misc_dev.h |  24 +-
 drivers/virt/nitro_enclaves/ne_pci_dev.c  | 240 ++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h  |  47 ++
 5 files changed, 885 insertions(+), 265 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.47.1


