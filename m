Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B33E606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=o+GaJIzb
Received: by kanga.kvack.org (Postfix)
	id 122A56B05B4; Sun, 29 Nov 2026 13:23:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0FB3C6B05B5; Sun, 29 Nov 2026 13:23:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 037E06B05B6; Sun, 29 Nov 2026 13:23:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D13E06B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:23:52 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C1AB9C08DD
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:23:50 +0000 (UTC)
X-FDA: 85488980220.26.D11BA6A
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf23.hostedemail.com (Postfix) with ESMTP id 99E4C140003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:23:48 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=o+GaJIzb;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795976628;
	b=xSRl73rVsjsuvE7Rk0VY1CC7hXmcUCPgcg+j2mhfi2h2bd/9WBXQApofotzi72XjiYauwN
	TRyb5BQkD2V5HoqVcdkaeHNkPeFRo4t5Hnp7sYg/7myoZMXh2VkZSUfL49ji12Vyjv+HKp
	zBRdSVYRWhlBy2o4WR5M0IwTM4QZSUg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795976628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s/f15TlOSe7ye3TxZrNREh6cCcaBH4jfENlzsISvsIA=;
	b=ETavOvK4bPz59dOy2byYA+IMaew7MND+CxJzcbtuhl/25McXC59ygw8bgT/+BQQe1duiwT
	bO85sM7GvTi2kv5CS/iYr4tj3UU/WgHcjbQLau7Su50rGIW3+LIoxBjzOTLOnvIt8hwEb3
	Iai70ZJVPSpzJHyOVNdMrpXTorUSF+8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=o+GaJIzb;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf23.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795976628; x=1827512628;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=s/f15TlOSe7ye3TxZrNREh6cCcaBH4jfENlzsISvsIA=;
  b=o+GaJIzbYXt2oH3RZDvir/dRds5L+7kHpPTtF3r7bl4KHppu0XGflSht
   ljmmAw8JfAkKA1dGLnhhNasqXGNhPAoQZImBv2nc/uGQd1Ibx70v6Tfn8
   Gb0+5bvPqa63SpqYPv/ZSBGI6MrR+ADv78wvtuuo03C5MAPSQjvt9guVV
   ppO2FfSKzq2e5SKUX024uC4oMsLLcNaGhS8iUlpTysEroyTTqYMMVK5J8
   r5dCwbMU6grWyxlVeUVy588pr6797OkU+z53gwjwW4rJLS54JmSpHdA4B
   uRZ9JCVHEJ8HpuI640WeXRUzyAii/p2lBM6Kbh7CDfjs8QLvQO/aDpXXv
   Q==;
X-CSE-ConnectionGUID: /X5I1IjJS0+G9L7zBpxABQ==
X-CSE-MsgGUID: +PkNYWJ9TJen/3jdY7lixA==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472540"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:23:43 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:19281]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.30.201:2525] with esmtp (Farcaster)
 id 8763eb20-d959-4c12-8a77-7aea6a9efdb6; Sun, 29 Nov 2026 18:23:43 +0000 (UTC)
X-Farcaster-Flow-ID: 8763eb20-d959-4c12-8a77-7aea6a9efdb6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:23:43 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:23:39 +0000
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
Subject: [PATCH v2 03/23] nitro_enclaves: Request write access to enclave memory regions
Date: Sun, 29 Nov 2026 18:21:32 +0000
Message-ID: <a48ddbd883c17a1520b5dba9c5d84cf0dcc2c9d6.1795965038.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Stat-Signature: 5kqomy187qrc4oj3rxyi8eqdtozpq4dc
X-Rspamd-Queue-Id: 99E4C140003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795976628-714477
X-HE-Meta: U2FsdGVkX1/uNJ3Ufxu+msuRpqfL1XHKUy0s2S9zDdVYqeixRxlzkbrWu7qnL+25liZLzyZ+k0KyRTVndIPSxKJBUyr+k8qwv+5rM4XGZI0143UsB6On8KGFjko0YJdWXNIkOBAC50xrI1C9kTtp/bPCKfUzVf2Bg7TAxneaeuMhjY1FbB5rRfrnZVI1lGZVPctRkSaM8ybJ6GsA0yvty4x5jfw6f3FHbV2JvHCvYwwXkQiyq2qaZqSmXjZXm/cSGfo2MJkEog+6rEJmGj+fLwJFhkTtjnLG2ujmfHcg2CEzL+jPgfQPl/Nwg6CN6l+wmUlQGX/wIZjDCjFG3oMK40X0tIQBAkQaM0UujNMfvALN+ru9R7aOwyl+s9PPd2u+B5yZG5cL34ZbLwhpqW5pYMuX39OlxLotFgu9kjObBn4cpqjERMY89dbS6mRD7f83pPERlKL7Fcuyy6iN8bZ/86rIp6EfABRAw26AWZhr+A3Wb8RADdWCrh3TWMdrt/+P2l3UxSx/JraIA8702ppbmnLmweLVg6aHt6LsF6G+TK/ASOvM55QpvmmRauNu0H+lRNwn/nl2ckiQWylu4r6jpfi/7bRSTAcNWGCDWl3Ul9doI3rzKThRJ6U2wpntP/Pu7sj5ePQHrc8FW+1pscSaUZ7ojsDnPRtlGp7rbT8UzvFsbFRqWU/EVN8RL8i3JnzDrib1uIsvv8HmVN7VwQ1m/C9zywQNPJZqtaTMAYP3LnwP0Hq3Vuy11WqgGFOKyWIqiX1K3tNlHkwb0AWTIC2ll2v7GxKtEgjk5mGKV22HfR6nGNaRrunQyD2Pmh3TkzG8HPHeJ2wROMXr0prgu8+X3HLVgYqsX7LnTUW32uoqICLAUhOpiWRyWi84FcoGcd2CRQEJXhxp/eS5UatsA/SocHLz2Ei1dSJEFufEo3Ux8r9AKcf8S8JDTlhGt+3GiypeQRaQ+HHlFf5sIizgT/C
 yRHnRorl
 /Y4xuqPL9uIvnaXDlkr2Xpypk2B45lihYwZWeWKIh8qYmyH/DHQmXjQfvOws7r1RRb+aQH/vzhUHNS9n5XQvgKnZlwo/63vkWl9HBmTLKcE4H0e7zIYVS7KpwfT1eXabEn0CLiUYEEhAJoRrBatWe5Uqo+HKJ1t5QjQJAUm7clc/qTQ3qW58O0PwQD2/wC9RMeODXmS9PlsjTpvlvnqciytIMKIQdckTztQ3v0joQq8ILIdvfSVJNXJlLIkLqDaomjbyrsjxlOkyKmFPS+XQTDmPvhhse1f2YUNqRHZswiyW7UrjPLdsaAmfNruVDLypRRejwncskCWiTgCP6zIUwnROMHTu9lQrYPk6lrH1zlHJETzOQSTQCU3OG4GnyJrtg7ucPXz/KQGd1XaW6rx9iA9m1t8WoIiJ01MNNALjwv7DKjE0xeymNQQZjvLUJvooogX5Snj/jhsYpn+hdjQjNHL3RWq007l1olp3XCywGNkERrG99YoLYqzXqceZ0+ng2g92sY42RTr54y5YiS7Q4jlaj9OzxxXwxbKod3U6x+5JUKqhEpEWTnLBF8eaHFE8uClA/oDjaHX2wUW04jgQpXYMEFTqj7EAB/pUeZ3PfzoK59VT3MCHTdu8UfJl9Uu8FuoR2JySE4qabFHjhCdqn0zu96f0HEy2Wb/klJsf6X7dJKjHLBp6pZmEMUCS5DQuR4B6pDTwy/aJvJYgBmP/UkRnCXWgm8hkWJoMXIvvy5qYKyDZ9onEoXR4PaJpL/GTS+2BL/yBwKtIVlvpbiPIMrURTph7IVRrT4ujpGR/OR+wzIwJ3nTh0bzFkGHegbesbcByfoliXTzaGI9I2ADYGHcibThWbnm7guLz/w24uJRCOKRMDK7jZXE23Tddd6rkMc5/akrsLRb5agou37ZNhsFV/Ztd1VW6tCLIbMR5VZSID+ekXJ5tkt+5O/HqerixEOwh4
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NE_SET_USER_MEMORY_REGION takes its page references with
get_user_pages_unlocked() and plain FOLL_GET, which only asks for read
access. The Nitro Enclaves device then writes to those pages for as long
as the enclave owns them. So we accept regions that the calling process
cannot write itself, for example a PROT_READ mapping.

Enclave memory has to be writable by the process that owns it, because
the device writes it. Pass FOLL_WRITE as well, so that
get_user_pages_unlocked() faults the pages in for writing and fails with
-EFAULT when the mapping does not allow writes.

User space can see this change: a region without write permission used
to be accepted and now fails with -EFAULT. Callers that map enclave
memory PROT_READ | PROT_WRITE, like
samples/nitro_enclaves/ne_ioctl_sample.c, are not affected.

Fixes: 7dc9d4309fdb ("nitro_enclaves: Add logic for setting an enclave memory region")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index a50dc4f737b55..bb16a35f82fc0 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -961,7 +961,7 @@ static int ne_set_user_memory_region_ioctl(struct ne_enclave *ne_enclave,
 		}
 
 		gup_rc = get_user_pages_unlocked(mem_region.userspace_addr + memory_size, 1,
-						 ne_mem_region->pages + i, FOLL_GET);
+						 ne_mem_region->pages + i, FOLL_GET | FOLL_WRITE);
 
 		if (gup_rc != 1) {
 			rc = gup_rc < 0 ? gup_rc : -EFAULT;
-- 
2.47.1


