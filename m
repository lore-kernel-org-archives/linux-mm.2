Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FC1F606A332
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 18:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=tFUpRF2K
Received: by kanga.kvack.org (Postfix)
	id 9E9506B05CF; Sun, 29 Nov 2026 13:32:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99A496B05D0; Sun, 29 Nov 2026 13:32:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8892E6B05D1; Sun, 29 Nov 2026 13:32:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 64DEF6B05CF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:32:33 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 04C761608CE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:32:32 +0000 (UTC)
X-FDA: 85489002186.05.AD23E06
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	by imf08.hostedemail.com (Postfix) with ESMTP id AC80F160008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 18:32:30 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=tFUpRF2K;
	spf=pass (imf08.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795977151;
	b=UehpNteuUZglvpsWV8TBQHhBXDgkTDedkGg8uXT9mWp8OVXuhLMPOca+vF77fk5veL7qBt
	02WQYjKMlGpb/2qZ8jBX6Lxf0y8mEV5pPcul/xDjcyS53iOvF96LBe7nDZKsUGHFHc+3iY
	FcwcCKCcK/2klMWWa0j4e5SciHmC1eo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795977151;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H3jzCwVUR0Vp3ffCDLtoGBEJLuUzzlXOvoN4wq3dnbQ=;
	b=MlQJxXd6Z5ktCXhEkqKZHp/mznYglsoLFL0NlBhppntGommaO/zA5uQ4hsjw2NaW5ZeDMc
	1oAJafNEq95C10A7GugXngAhwpfj6vEjMchj4TiXxkDvxsFvbYkfNdplM7+ylQPH3Dba5L
	L+xYd6Rr+UqkvwD2c05QMmv32y6kVT8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=tFUpRF2K;
	spf=pass (imf08.hostedemail.com: domain of "prvs=786c6b92e=graf@amazon.de" designates 52.26.1.71 as permitted sender) smtp.mailfrom="prvs=786c6b92e=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977150; x=1827513150;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H3jzCwVUR0Vp3ffCDLtoGBEJLuUzzlXOvoN4wq3dnbQ=;
  b=tFUpRF2Ks1mAbPEfAi29V/oKbckpN66YWZopVUAwzwQORyK2O76Gbx0z
   njUUw3lr+JTihQ4t/bubEXIEdjENF5owlHk+lQGsggZKoRSj0C9FNtIYp
   pJTKuXuxLQEhz5ElqrzXinOFwJ4BRhRW76sMxqzqrLkjxWseI1BUr2FTi
   p/GX1frlyB8Gy4HprXUl912bO1fL19b3zy9PWRMrtKN26GMsJurWOY7zI
   vArFC/+c1ciFJ27OAo6KDvKd1dPB7UcANN2rfmJuR8S1d1NW9K793+ECe
   I1DcKyPl+cNCp1lUxIq7Xs8J4x70gwrQltoz7/KKtzBxt8QoDQ9/OMuSu
   Q==;
X-CSE-ConnectionGUID: XleY3PTvS0SweX1Y4EVd5Q==
X-CSE-MsgGUID: xiZLFb6bTm6uPwrfANOL1w==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35472944"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:32:29 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:17818]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.9.125:2525] with esmtp (Farcaster)
 id d5acba9c-6047-4ea3-b68f-fd759c9df1dd; Sun, 29 Nov 2026 18:32:29 +0000 (UTC)
X-Farcaster-Flow-ID: d5acba9c-6047-4ea3-b68f-fd759c9df1dd
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:32:28 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:32:25 +0000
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
Subject: [PATCH v2 18/23] nitro_enclaves: Free the CPU pool that ne_exit() does not see
Date: Sun, 29 Nov 2026 18:21:47 +0000
Message-ID: <123ac5d978ee6892bc0a1e658edaad13159c1565.1795965039.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspam-User:
X-Rspamd-Queue-Id: AC80F160008
X-Stat-Signature: pxkftzrmw1ur6y6czseejnnybyagcmoy
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795977150-687436
X-HE-Meta: U2FsdGVkX18QdznxhlT0mlgah2w5xEBtbpmVCbPIlzKhov5IcatFoI46H8325TRUg/RUiFl7VV9zCAgQClqGWLoX5WiwnBpZVTXl+ANnp5qMFRmkNuWFK2G06IWpk1kis9eAYcdJnZQP6giz/IRoxmihAdiqi8oSTY4nyJSJJX1F8abTMOPJVLyBbHRiKG5lwZzo60e6jeuhS3FbhZqm4qtiMNQS/79K0gZaid/BPJ1Lz1QkO/HTgFtOYIiatYQOBuHCejHpJOeqknCOtK5qrlvbGLnWNMC/sCrd+iUxfssjf/sbv1ar+Z1+UTZ5/LIbY6y248ReCYdYvdpDCMhpwJ8rqtflhGm6L0sJ/dw8Gopcpwpsa8wtPY1nMEem6YcVOWWcazrMG06RQYGEM9TmWDXqKxp1Yp/WpfKy25sZ4VwLwwz32E50WFo+fkljLOjTwL7rSk0Fejp3VWsoMaqq2Y++62N+rjxskkT5zmjWzEX8fOWd92LKzuut5oHyM6Sj0eFBeevbWK0WkDl+HhDUcTd+aFXB7M/vHhqAjMyZnUYKZTDVXKkVthPGcXK8j5mjDDFWISDr92Dld1Ft29E1UuGIzO39e+1jz4dpI7csXLkX8TSyGaFW8uNHcx03NxPHFpYuMrf6bZu5TKK7padlt0HyYSqam9Zv804DB0t68b96e0XI0pLbBtVTvt4LKEO0rx3E72mN6MBN4LFHQgZc9UZNPbqY3cuOOru/zUqu+ssYWy1cYLlvCflQjXlp9sZ+n4LM12AMCSqS57IvmO7Vhe4IbPVGSW9rrowzcleIthZjQhJ8meJgDGAycbuKNXzyFkeTBNynOWWVCDFYShqOhW6GptxNl58jiqu3GMj1LZnCv9fAT5guyYZPU/5cBpHHRaTge1wYMre+Yv4cL4+XYmbz8I5X2adEPIlrUj9nzPmMNO0NXi6Goj1JtSPp9vXatOl12GBhmIdnjkVCmmL
 TPNn0esj
 FUXpFe+fZEEDZnwdH9zH/Yk65qt52zWcNBeJaXCg5j6PIJnscOP4tG+cPu1mZixgKGvHtSweFvnVWkCtx9i2tEF6z9LtcqJ+klfo04jxQq939mVfmxHawnHBTTrdiU8Hga4r0A6rmqL690eUXdfz3bpb8PJhO7EBhUWzogj7Rbg3a7/6IsyA+nO3XeD+Y+B3EIizm7/6rSlJDn/fsKm02GJDpXzXuI3vAPnHdcw/x42OXrF8wHU53BGKX30MICijv6mHXJij5B7Z2xrc8j6BBbXw7vmAfsngWELy/jkA2cK9GxkJTkB0Cf+O4TChIVdCRH5NENkCCzhhI4NP0lPspctMu1Nbr1h6w1gTTdPGLBlSMzENMs8yAmQn2weRV0vwQ5KdSgzADRkZAnz9o5pzhWBfoNFNwhKExeYhp/0hq9xa8orGxDAtK6NQj2JQ7FOFuAuQMRf8BHYosOZHUMz5z4lx2hQiyCWbGUyZM62opLrIRJ5zcbRgGRk/AtX67eR2TdWyJD4eMihPVY4BLIRjeVF5UlzfJmuf5hEAx/ucmT8YDFIKwFPo7VmHvNzCdHimkDemctR+txLlX4Gtasji3c13da0JjUWiXPegBXv5KtaqMXOVAnEKVe0PivfCg4G08cwl1hEhkxb6NBAk4wmY4bGSFuQkvXxAxGbQgfd/bPCZFMZ2e9+i46drjhFw91WvoxTt2Ft3L7UbzujnZby7Mez6xr6eKBOepF8c34Y01okZOS2MDSluWfCXMORPde6aRDzxe0F6OvMZFsEkKVWvjWUjt6es9VSZcWFIN+I/DU/hno4Drz6MLMuXxSEowxV+6vo0xd2bTWxaP7414NiYrsci+BCofSVjN+ypyNCAWdnly1iyARRUbH8ZWGRiAwKFqxbDb+vgaz0KBWJXUvC+E6aXLugyjwui7hdLtGWB8dzSxIks=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the kernel command line carries nitro_enclaves.ne_cpus=, modprobe
passes that value to the module ahead of its own arguments. A
"modprobe nitro_enclaves ne_cpus=banana" then builds the pool from the
command line value and offlines its CPUs. The second value fails to
parse, which keeps that pool and aborts the load. ne_exit() does not run
for a failed load, so the pool stays allocated with its CPUs offline.
Every later modprobe fails with "CPU 2 is offline, has to be online to
get its metadata" until someone onlines the CPUs by hand. Any other load
failure after a pool was built ends the same way.

rmmod can leave a pool behind too. A write to the ne_cpus parameter
takes no reference on the module, so ne_exit() can tear down the pool
while the write is still offlining the CPUs of a new one. The write then
publishes its pool after the module tore down the old one.

The module loader calls the free callback of every parameter when a load
fails at or after the point where it parses the arguments. It also calls
it on unload, after removing the parameter files, which waits for any
write in progress and refuses new ones. Tear down the pool there.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index f5d723cebb348..232bdc651f833 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -86,10 +86,12 @@ struct ne_devs ne_devs = {
  * a kernel parameter e.g. if multiple sysfs files needed.
  */
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp);
+static void ne_free_kernel_param(void *arg);
 
 static const struct kernel_param_ops ne_cpu_pool_ops = {
 	.get	= param_get_string,
 	.set	= ne_set_kernel_param,
+	.free	= ne_free_kernel_param,
 };
 
 static char ne_cpus[NE_CPUS_SIZE];
@@ -591,6 +593,23 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	return rc;
 }
 
+/**
+ * ne_free_kernel_param() - Tear down the NE CPU pool when the module goes away.
+ * @arg:	The NE kernel parameter argument, unused.
+ *
+ * The module loader calls this when a load fails at or after argument
+ * parsing, and on unload once the parameter files are gone, so no write to
+ * the parameter can still be running. ne_exit() does not run for a failed
+ * load and can run while a write is still building a pool, so tear the pool
+ * down here too.
+ *
+ * Context: Process context. No driver lock may be held.
+ */
+static void ne_free_kernel_param(void *arg)
+{
+	ne_teardown_cpu_pool();
+}
+
 /**
  * ne_donated_cpu() - Check if the provided CPU is already used by the enclave.
  * @ne_enclave :	Private data associated with the current enclave.
-- 
2.47.1


