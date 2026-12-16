Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2CD9A606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YIauryMe
Received: by kanga.kvack.org (Postfix)
	id 451BC6B05BA; Wed, 16 Dec 2026 04:57:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4294F6B05BB; Wed, 16 Dec 2026 04:57:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33F6C6B05BC; Wed, 16 Dec 2026 04:57:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0855F6B05BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:57:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9065DA0999
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:57:24 +0000 (UTC)
X-FDA: 85549393608.02.A264391
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	by imf04.hostedemail.com (Postfix) with ESMTP id 41AB64000D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:57:22 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YIauryMe;
	spf=pass (imf04.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415042;
	b=w18Cimbv3PbMQO7DSSX0lnlzRMG/CcmBHYEcZ+t+IPA9zZtXwLinw6H1FjwMXg/YL0ML3V
	tC0B+xTlArOZWGT3iHvJM0Yg1MbKFvSOCuZd2f1jrhkDIJBtAARj21gL4DGyYtKEcZAbIz
	mGq3tKMwAE/ccCsxHLVpuW7JBCLnnrk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=so4CFhPk/YgVwy++hlEwDcXZOgR9ZUK4NpAGA2rc1/w=;
	b=Rv9diRwIxT53vJDtsxX74IznKQaaAOKvOcPBkFlnUvsWIbGjR/zd30C/ddxBXjeBEkQ4Fk
	mE3yw0hmwUIXYdI/xFXjSBs12qP+xd182mvTZzC97obNEy+Hh4yKlxP2973nWEYreTo5Xz
	50kI4JyR+ZZppI5f+euVp8x7R2Rqv+c=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YIauryMe;
	spf=pass (imf04.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 35.162.73.231 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de";
	dmarc=pass (policy=quarantine) header.from=amazon.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415042; x=1828951042;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=so4CFhPk/YgVwy++hlEwDcXZOgR9ZUK4NpAGA2rc1/w=;
  b=YIauryMeOtILENH6DRjHmyRfEtRD3QT5ue42ZC+aZ/asFXcoz6flT7lH
   wD+8dUmqp7xCQaJH6NIgOGSlt3KXQtbeeyGxCeM3z6ja0XztMi/mtJHVl
   NFk+m62p0fCcWdIt678nW8PMn4iLt0cAvU3X4PuV5/d2pp8zIhzNkD+oD
   ETw9gOwJ2YVkHKem5xtgOc+shD1nDWGGYM51iWzmYUnk5WzZkaXC6ZJTR
   xYsIbKdp9GqLHyTHMQzIRvpYuf6sbGQPLFGcMwBJzeIYK8jmaEcY6SDPO
   iDm5l+Z0ODKv94mZ2d7PcM1oeThGIkCAJG+1G58UjCEMFsxarrXKAds+S
   g==;
X-CSE-ConnectionGUID: lUeGxotIQXqkg/TA/9M4cg==
X-CSE-MsgGUID: wPn38u4sRDK3tHLOPDkTWQ==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36971415"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:57:18 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:29366]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.172:2525] with esmtp (Farcaster)
 id 9a8b4710-ad29-4d74-bb64-33a19eac0e38; Wed, 16 Dec 2026 09:57:18 +0000 (UTC)
X-Farcaster-Flow-ID: 9a8b4710-ad29-4d74-bb64-33a19eac0e38
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:57:17 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:57:11 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 03/40] nitro_enclaves: Expose CPU pool state under sysfs
Date: Wed, 16 Dec 2026 09:54:39 +0000
Message-ID: <90aa834f0e569140aac257883ffb60226c27b98a.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Stat-Signature: 4f7og4e85bbtdti7gi8k5or8yrzknutq
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 41AB64000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1797415042-909206
X-HE-Meta: U2FsdGVkX19eihoCXz4jkIixbE+EjIOsLWlV2JQYnaspDZ5OC3TtnITC0lTR1KLZazILCCwkbUUtYHpvMU8VkiWCfOkWkJz+15UpZ17lONcv0pA2KkgV7jkuuPgZ7ApDiW2wVK69mIOOlkg7MfQSPEnCSY7GE6WHA5k6kAEj14bjIu0999Iv/rebqewv522lbwFVFVR7eFUtJFKunshF7i3jwn8LbLtD7I/c80FeXk4ZxZSMIw+hbR1wesDKSuaCrsiihhuXuJVe6oTaUbMtEe1dumw/qiU1r+B4PyAoxe9V347r/C1utGhwe/QzmT+m1LcFNGU+FG+iuY3mb+0GMyxS8LxKpOYEZac8N6SPEAvNfeZfQMpfbquwnLCuyD8tJ6HOfoDl/pivu/TCUp8Eja6vCpRvOznLsonvpBA8m+MCkl6L+D5QmNJUga0hmvosA/lLIAj5ds8wXBXLgfJleedFaharz2GiD/DIl40nzwyyO6lqvJzqPhbvvTEFOCErpUfZgK/p4w8XHhEQ9Rryxqtk3HdibNPyrTAL2VRM0JWXKwljv0BQWbukL5lm1IaMrJ2JEJ3CLsdryMTvD+N8MCzuX6qUvjGnD757uogmnMZ90+owoMsFRi+HtcdKyyAinXDn2kmZz+Ttv35NJKymYpwQDZpbVteRl8rK1MILpGX/uaNI4kRrgrw4Mjco7Mvc1Y0YIf0q3K19WE/9FmuW9Ebm43gUOyHhP0mfxStfU8P2IlxJb4d0QnJTOq0eqGrUU/9yzCnOdbMRkL+/hrnIt+CHiKeFbRO8VJiVTD2C+WK4eNxtoUhqHaXlGPSwf3Eb+6fkKAudD9ULT6a9UybtI54YwM2JMAa4n63oy1ayODZcQOOPvSj90CRPvpNGQl4YJfulX3NaM99BtgrQjmpt6VMqdFHumlSit1PQtcqMjGx91EiyNhfqb62j2aFLyKQbOAd7Cedcrfpz6M3oLP3
 Hhacyklr
 mCOSGNFyWUor32eIn8j5OpNHOX8TH/VzVpVT3koHRfWwBbajXYw+NZnyRL8/891abI9DB2y7BamJsM23gHUGrnTIdx/bDDG39vF069ky7gRvPQqDjpddzyqQom/iIxeyIs+cy1Yn69WA4eyt7CDnB3TSCTmN8Fl1D06K91CnrdceSX/kJhC4pLPI5TR475O/BG8FZAueR+iSsHx10LRZlDy1ZLE1hbUm8msa8X28ztnMOdLTPZ4VTjtVpqw8Be10RbShMMhN56+B/2oDRVvXGl3lU6IHVMUsQR5haZyKf6Jm/n5m8p+dpvOozDnpHeqptDFITxpLE07bezlKbPEiINw7NdLRTrddyDd/CL4G0pdPMIJ2XrxRqR5mSnACVU5OGXPLky7DJCFEtNPOAg3K3wSqVPupe6YjQREY0krqVG55CpXgkiyttti8DU+iCroHOx9YBgDHG+L+mOCKazuxIgZciNkesLP9jM1mvRlzfmecXMlQWPvYgq82FpAkoXANv++Z+kC/9bsYhdxYJCmwfW9JamM1Z6lkR1/+nZCPDaXTw05LL4HmoA0Jny8CMzEUfEiGsCXtUsLyZg8KNWhR0Y8w1BNnQgo1mMcB2MjobttLAQ0GogMDNA5lICoJq8aI1O1DvUwSmELTYEScXHtqsR0VmHSNAdp/x1GF+4kHM1syQSbREkfch0ZhDeRxJG83KH6+Txf3vCJLtXumxlJS446g0vTNO7y4Enm/HBLyAPCp7vFG7w6z+mylfUoyNSqRaHMQYI4OH75xxqHM4waejlPkZRB5+41WIVL5HVTfIWvF5cEBT+2Opg9MsJOlsWmSQz2mMSeu1mXD7MmVestpHtkMXV7nKoLJVg9DnwTkp3M/7IwW87DobfjC5QyueM6nA2uJb8uPlbS1oGmeP+44xMyRvurCI9gsb9Sx1NJjaOICKvnWTh/wRTkkodE3VQAGFI9bfS5IQnXmwsOX2Q1zA/38WMyXI
 vJ3KtgIb
 +LT3pmPvg3ivGUl1Xk2dLuEaL+wz0WoP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using the dedicated CPU pool, orchestrators need to know whether
there is actually capacity left to spawn a new enclave or sandbox on
a given target NUMA node. The easiest place to expose that is sysfs.

Report the pool under
/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/: total, used and
avail, once as total and once in a nodeN subdirectory per node.
The files are binary attributes, because a CPU list can outgrow the one
page a device attribute gets.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Adapt to the CPU pool fixes that build the pool before publishing it
  - Set the sysfs CPU masks at publish and clear them on detach

 .../sysfs-devices-virtual-misc-nitro_enclaves |  75 ++++
 MAINTAINERS                                   |   1 +
 drivers/virt/nitro_enclaves/ne_misc_dev.c     | 421 ++++++++++++++++--
 drivers/virt/nitro_enclaves/ne_misc_dev.h     |   3 +
 drivers/virt/nitro_enclaves/ne_pci_dev.c      |  16 +
 5 files changed, 489 insertions(+), 27 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves

diff --git a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
new file mode 100644
index 0000000000000..596054b75e0cf
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
@@ -0,0 +1,75 @@
+What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/total
+What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/used
+What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/avail
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	aws-nitro-enclaves-devel@amazon.com
+Description:
+		Read-only. CPU-list strings describing the Nitro Enclaves CPU
+		pool. The pool is handed out a whole core at a time, so these
+		files name threads but move in units of a core:
+
+		total
+			every CPU thread dedicated to the pool
+
+		used
+			every thread of every core an enclave holds, including
+			the ones it has not made vCPUs of yet
+
+		avail
+			every thread of every core no enclave holds, so the set
+			a new enclave can draw from
+
+		A thread leaves used when the enclave holding it is freed.
+		A release that fails part way through keeps the thread in
+		used. total changes when the pool is reconfigured, which
+		requires that no enclave exists.
+
+		A read longer than one page is served in parts, and each part
+		renders the pool as it stands when that part is read. A thread
+		that changes hands during such a read can be missing from every
+		part, and the parts joined together can fail to parse as a CPU
+		list at all - see the warning in the kerneldoc of
+		bitmap_print_bitmask_to_buf() in lib/bitmap-str.c, which
+		bitmap_print_list_to_buf() refers to.
+
+		NE_ADD_VCPU auto-pick and NE_ADD_ANY_VCPU each look for a free
+		thread of a core the enclave already holds before taking a
+		core out of avail, so the thread either returns can be one
+		avail does not list.
+
+		A read takes the pool lock, so it can wait for a write to
+		ne_cpus to finish.
+
+What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/nodeX/total
+What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/nodeX/used
+What:		/sys/devices/virtual/misc/nitro_enclaves/cpu_pool/nodeX/avail
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	aws-nitro-enclaves-devel@amazon.com
+Description:
+		Read-only. The cpu_pool files of the same name, over the
+		threads of NUMA node X alone. There is a nodeX directory for
+		each node that was online when the device was probed, and its
+		files read empty for a node the pool holds no thread of.
+
+		A thread appears under exactly one node, the one its core was
+		on while that core was still online. The driver offlines the
+		threads it takes into the pool, so
+		/sys/devices/system/node/nodeX/cpulist stops listing them and
+		is not what these files are cut from.
+
+		nodeX/used and nodeX/avail are cut out of nodeX/total the way
+		used and avail are cut out of total, so a node file and its
+		pool-wide counterpart cannot disagree, and the nodeX/total of
+		every node join to total.
+
+		NE_ADD_ANY_VCPU takes a core from the node it names, so
+		nodeX/avail is what a request for that node can draw on. What
+		is written above about a read longer than one page, and about
+		the free thread of a held core that avail does not list,
+		holds for these files as well.
+
+		The directories appear once the device has been probed and the
+		misc device registered, so a reader that opens the misc device
+		the moment it appears can find cpu_pool empty.
diff --git a/MAINTAINERS b/MAINTAINERS
index 6362229368c09..687b46e7d067a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19913,6 +19913,7 @@ R:	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>
 L:	linux-kernel@vger.kernel.org
 S:	Supported
 W:	https://aws.amazon.com/ec2/nitro/nitro-enclaves/
+F:	Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
 F:	Documentation/virt/ne_overview.rst
 F:	drivers/virt/nitro_enclaves/
 F:	include/linux/nitro_enclaves.h
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 8c3e8d0354e51..7ab89f36dd024 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -12,11 +12,14 @@
 #include <linux/build_bug.h>
 #include <linux/capability.h>
 #include <linux/cpu.h>
+#include <linux/cpumask.h>
 #include <linux/device.h>
 #include <linux/file.h>
 #include <linux/hugetlb.h>
 #include <linux/ioctl.h>
 #include <linux/kernel.h>
+#include <linux/kobject.h>
+#include <linux/kstrtox.h>
 #include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
@@ -33,6 +36,8 @@
 #include <linux/range.h>
 #include <linux/slab.h>
 #include <linux/stddef.h>
+#include <linux/string.h>
+#include <linux/sysfs.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
 #include <uapi/linux/vm_sockets.h>
@@ -95,18 +100,6 @@ static const struct file_operations ne_fops = {
 	.compat_ioctl	= compat_ptr_ioctl,
 };
 
-static struct miscdevice ne_misc_dev = {
-	.minor	= MISC_DYNAMIC_MINOR,
-	.name	= "nitro_enclaves",
-	.fops	= &ne_fops,
-	.mode	= 0660,
-};
-
-struct ne_devs ne_devs = {
-	.ne_misc_dev	= &ne_misc_dev,
-	.lock		= __RWSEM_INITIALIZER(ne_devs.lock),
-};
-
 /*
  * TODO: Update logic to create new sysfs entries instead of using
  * a kernel parameter e.g. if multiple sysfs files needed.
@@ -165,6 +158,19 @@ static const struct kernel_param *ne_cpus_kp;
  *				ne_setup_cpu_pool() offlines them, because
  *				cpu_to_node() is not documented to answer for an
  *				offline CPU.
+ * @node_cpus:			The threads of the pool on each NUMA node, indexed
+ *				by node id and sized by nr_node_ids. It partitions
+ *				@total_cpus: a thread sits in the entry of the node
+ *				its core was on while that core was still online,
+ *				which is the node @core_nid records for the same
+ *				core. NULL if no pool is set up.
+ * @total_cpus:			Every CPU thread in the pool, as parsed from
+ *				ne_cpus. Empty if no pool is set up.
+ * @used_cpus:			The subset of @total_cpus that enclaves hold.
+ *				A whole core enters when an enclave takes it
+ *				and leaves when the enclave is freed, in
+ *				the same two places that move the core out of
+ *				and back into @avail_threads_per_core.
  */
 struct ne_cpu_pool {
 	cpumask_var_t	*avail_threads_per_core;
@@ -172,12 +178,330 @@ struct ne_cpu_pool {
 	unsigned int	nr_parent_vm_cores;
 	int		numa_node;
 	int		*core_nid;
+	cpumask_var_t	*node_cpus;
+	struct cpumask	total_cpus;
+	struct cpumask	used_cpus;
 };
 
 static struct ne_cpu_pool ne_cpu_pool = {
 	.mutex = __MUTEX_INITIALIZER(ne_cpu_pool.mutex),
 };
 
+/*
+ * cpu_pool/ sysfs group on the Nitro Enclaves misc device: report the CPU
+ * pool occupancy.
+ *
+ *   /sys/devices/virtual/misc/nitro_enclaves/cpu_pool/{total,used,avail}
+ *
+ * The three files are CPU-list strings rendered from the pool masks under the
+ * pool mutex. avail is what is left of total once used is taken out of it, so
+ * a read has nothing to work out that the allocator has not already decided.
+ * They are binary attributes sized the way the per-node CPU lists under
+ * /sys/devices/system/node are, because a CPU list naming every thread of a
+ * large pool does not fit in the single page a device attribute is handed.
+ */
+
+static ssize_t total_read(struct file *file, struct kobject *kobj,
+			  const struct bin_attribute *attr, char *buf,
+			  loff_t off, size_t count)
+{
+	ssize_t n;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+	n = cpumap_print_list_to_buf(buf, &ne_cpu_pool.total_cpus, off, count);
+	mutex_unlock(&ne_cpu_pool.mutex);
+
+	return n;
+}
+
+static const BIN_ATTR_RO(total, CPULIST_FILE_MAX_BYTES);
+
+static ssize_t used_read(struct file *file, struct kobject *kobj,
+			 const struct bin_attribute *attr, char *buf,
+			 loff_t off, size_t count)
+{
+	ssize_t n;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+	n = cpumap_print_list_to_buf(buf, &ne_cpu_pool.used_cpus, off, count);
+	mutex_unlock(&ne_cpu_pool.mutex);
+
+	return n;
+}
+
+static const BIN_ATTR_RO(used, CPULIST_FILE_MAX_BYTES);
+
+static ssize_t avail_read(struct file *file, struct kobject *kobj,
+			  const struct bin_attribute *attr, char *buf,
+			  loff_t off, size_t count)
+{
+	cpumask_var_t avail;
+	ssize_t n;
+
+	if (!alloc_cpumask_var(&avail, GFP_KERNEL))
+		return -ENOMEM;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+	cpumask_andnot(avail, &ne_cpu_pool.total_cpus, &ne_cpu_pool.used_cpus);
+	mutex_unlock(&ne_cpu_pool.mutex);
+
+	n = cpumap_print_list_to_buf(buf, avail, off, count);
+
+	free_cpumask_var(avail);
+
+	return n;
+}
+
+static const BIN_ATTR_RO(avail, CPULIST_FILE_MAX_BYTES);
+
+static const struct bin_attribute *const ne_cpu_pool_bin_attrs[] = {
+	&bin_attr_total,
+	&bin_attr_used,
+	&bin_attr_avail,
+	NULL,
+};
+
+static const struct attribute_group ne_cpu_pool_group = {
+	.bin_attrs	= ne_cpu_pool_bin_attrs,
+};
+
+/*
+ * cpu_pool/nodeX/ sysfs groups on the Nitro Enclaves misc device: the three
+ * files above, over the threads of one NUMA node.
+ *
+ *   /sys/devices/virtual/misc/nitro_enclaves/cpu_pool/nodeX/{total,used,avail}
+ *
+ * One directory per node that was online when the device was probed, each
+ * holding the same three attributes. The node id is in the directory's name
+ * and is read back out of it, so the three attributes are shared rather than
+ * made per node. A node the pool holds nothing on reads empty in all three.
+ */
+
+/**
+ * enum ne_cpu_pool_view - Which view of a node's pool threads to render.
+ * @NE_CPU_POOL_TOTAL:	Every pool thread of the node.
+ * @NE_CPU_POOL_USED:	The ones enclaves hold.
+ * @NE_CPU_POOL_AVAIL:	The rest.
+ */
+enum ne_cpu_pool_view {
+	NE_CPU_POOL_TOTAL,
+	NE_CPU_POOL_USED,
+	NE_CPU_POOL_AVAIL,
+};
+
+/**
+ * ne_cpu_pool_node_read() - Render one view of one node's pool threads.
+ * @kobj:	The nodeX directory the read came through.
+ * @view:	Which of the three views to render.
+ * @buf:	Buffer to render the CPU list into.
+ * @off:	Offset into the CPU list to render from.
+ * @count:	Bytes of the CPU list to render.
+ *
+ * The node's threads come from the partition of the pool recorded while the
+ * pool's CPUs were online, so this answers for CPUs the driver has offlined.
+ *
+ * Context: Process context.
+ * Return:
+ * * Number of bytes rendered.
+ * * Negative return value on failure.
+ */
+static ssize_t ne_cpu_pool_node_read(struct kobject *kobj,
+				     enum ne_cpu_pool_view view, char *buf,
+				     loff_t off, size_t count)
+{
+	cpumask_var_t threads;
+	ssize_t n;
+	int nid = 0;
+
+	if (kstrtoint(kobject_name(kobj) + strlen("node"), 10, &nid))
+		return -EINVAL;
+
+	if (nid < 0 || (unsigned int)nid >= nr_node_ids)
+		return -EINVAL;
+
+	if (!alloc_cpumask_var(&threads, GFP_KERNEL))
+		return -ENOMEM;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	if (!ne_cpu_pool.node_cpus) {
+		cpumask_clear(threads);
+	} else {
+		cpumask_copy(threads, ne_cpu_pool.node_cpus[nid]);
+
+		if (view == NE_CPU_POOL_USED)
+			cpumask_and(threads, threads, &ne_cpu_pool.used_cpus);
+		else if (view == NE_CPU_POOL_AVAIL)
+			cpumask_andnot(threads, threads,
+				       &ne_cpu_pool.used_cpus);
+	}
+
+	mutex_unlock(&ne_cpu_pool.mutex);
+
+	n = cpumap_print_list_to_buf(buf, threads, off, count);
+
+	free_cpumask_var(threads);
+
+	return n;
+}
+
+static ssize_t node_total_read(struct file *file, struct kobject *kobj,
+			       const struct bin_attribute *attr, char *buf,
+			       loff_t off, size_t count)
+{
+	return ne_cpu_pool_node_read(kobj, NE_CPU_POOL_TOTAL, buf, off, count);
+}
+
+static const struct bin_attribute bin_attr_node_total =
+	__BIN_ATTR(total, 0444, node_total_read, NULL, CPULIST_FILE_MAX_BYTES);
+
+static ssize_t node_used_read(struct file *file, struct kobject *kobj,
+			      const struct bin_attribute *attr, char *buf,
+			      loff_t off, size_t count)
+{
+	return ne_cpu_pool_node_read(kobj, NE_CPU_POOL_USED, buf, off, count);
+}
+
+static const struct bin_attribute bin_attr_node_used =
+	__BIN_ATTR(used, 0444, node_used_read, NULL, CPULIST_FILE_MAX_BYTES);
+
+static ssize_t node_avail_read(struct file *file, struct kobject *kobj,
+			       const struct bin_attribute *attr, char *buf,
+			       loff_t off, size_t count)
+{
+	return ne_cpu_pool_node_read(kobj, NE_CPU_POOL_AVAIL, buf, off, count);
+}
+
+static const struct bin_attribute bin_attr_node_avail =
+	__BIN_ATTR(avail, 0444, node_avail_read, NULL, CPULIST_FILE_MAX_BYTES);
+
+static const struct bin_attribute *const ne_cpu_pool_node_bin_attrs[] = {
+	&bin_attr_node_total,
+	&bin_attr_node_used,
+	&bin_attr_node_avail,
+	NULL,
+};
+
+static const struct attribute_group ne_cpu_pool_node_group = {
+	.bin_attrs	= ne_cpu_pool_node_bin_attrs,
+};
+
+static struct kobject *ne_cpu_pool_kobj;
+static struct kobject **ne_cpu_pool_node_kobj;
+
+static struct miscdevice ne_misc_dev = {
+	.minor	= MISC_DYNAMIC_MINOR,
+	.name	= "nitro_enclaves",
+	.fops	= &ne_fops,
+	.mode	= 0660,
+};
+
+struct ne_devs ne_devs = {
+	.ne_misc_dev	= &ne_misc_dev,
+	.lock		= __RWSEM_INITIALIZER(ne_devs.lock),
+};
+
+/**
+ * ne_cpu_pool_sysfs_exit() - Take down the cpu_pool sysfs tree.
+ * @void:	No parameters provided.
+ *
+ * Idempotent, so the setup path can call it on a tree it built part of.
+ *
+ * Context: Process context.
+ */
+void ne_cpu_pool_sysfs_exit(void)
+{
+	unsigned int nid = 0;
+
+	if (ne_cpu_pool_node_kobj) {
+		for (nid = 0; nid < nr_node_ids; nid++) {
+			if (!ne_cpu_pool_node_kobj[nid])
+				continue;
+
+			sysfs_remove_group(ne_cpu_pool_node_kobj[nid],
+					   &ne_cpu_pool_node_group);
+			kobject_put(ne_cpu_pool_node_kobj[nid]);
+			ne_cpu_pool_node_kobj[nid] = NULL;
+		}
+
+		kfree(ne_cpu_pool_node_kobj);
+		ne_cpu_pool_node_kobj = NULL;
+	}
+
+	if (ne_cpu_pool_kobj) {
+		sysfs_remove_group(ne_cpu_pool_kobj, &ne_cpu_pool_group);
+		kobject_put(ne_cpu_pool_kobj);
+		ne_cpu_pool_kobj = NULL;
+	}
+}
+
+/**
+ * ne_cpu_pool_sysfs_init() - Build the cpu_pool sysfs tree.
+ * @void:	No parameters provided.
+ *
+ * The pool-wide files hang on a kobject of their own rather than on a named
+ * attribute group of the misc device, because the per-node directories are
+ * kobjects and a kobject takes a kobject as its parent. So this runs once the
+ * misc device is registered and its kobject exists.
+ *
+ * A directory is made for each node that is online now. A node that comes
+ * online later has no directory, and the pool cannot take a thread of it
+ * either: ne_setup_cpu_pool() refuses a CPU that is offline.
+ *
+ * Context: Process context.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+int ne_cpu_pool_sysfs_init(void)
+{
+	unsigned int nid = 0;
+	int rc = -ENOMEM;
+
+	ne_cpu_pool_kobj = kobject_create_and_add("cpu_pool",
+						  &ne_misc_dev.this_device->kobj);
+	if (!ne_cpu_pool_kobj)
+		return -ENOMEM;
+
+	rc = sysfs_create_group(ne_cpu_pool_kobj, &ne_cpu_pool_group);
+	if (rc < 0)
+		goto sysfs_exit;
+
+	ne_cpu_pool_node_kobj = kzalloc_objs(*ne_cpu_pool_node_kobj,
+					     nr_node_ids);
+	if (!ne_cpu_pool_node_kobj) {
+		rc = -ENOMEM;
+
+		goto sysfs_exit;
+	}
+
+	for_each_online_node(nid) {
+		char name[16];
+
+		snprintf(name, sizeof(name), "node%u", nid);
+
+		ne_cpu_pool_node_kobj[nid] =
+			kobject_create_and_add(name, ne_cpu_pool_kobj);
+		if (!ne_cpu_pool_node_kobj[nid]) {
+			rc = -ENOMEM;
+
+			goto sysfs_exit;
+		}
+
+		rc = sysfs_create_group(ne_cpu_pool_node_kobj[nid],
+					&ne_cpu_pool_node_group);
+		if (rc < 0)
+			goto sysfs_exit;
+	}
+
+	return 0;
+
+sysfs_exit:
+	ne_cpu_pool_sysfs_exit();
+
+	return rc;
+}
+
 /**
  * struct ne_phys_contig_mem_regions - Contiguous physical memory regions.
  * @num:	The number of regions that currently has.
@@ -193,14 +517,17 @@ struct ne_phys_contig_mem_regions {
  *			  full CPU cores.
  * @threads_per_core:	The array with one cpumask per full CPU core.
  * @core_nid:		The array with the NUMA node of each core slot.
- * @nr_cores:		The size of the arrays.
+ * @node_cpus:		The array with the pool threads of each NUMA node, sized
+ *			by nr_node_ids.
+ * @nr_cores:		The size of the first two arrays.
  *
  * Context: Process context.
  */
 static void ne_free_core_slots(cpumask_var_t *threads_per_core, int *core_nid,
-			       unsigned int nr_cores)
+			       cpumask_var_t *node_cpus, unsigned int nr_cores)
 {
 	unsigned int i = 0;
+	unsigned int nid = 0;
 
 	if (threads_per_core) {
 		for (i = 0; i < nr_cores; i++)
@@ -209,6 +536,13 @@ static void ne_free_core_slots(cpumask_var_t *threads_per_core, int *core_nid,
 		kfree(threads_per_core);
 	}
 
+	if (node_cpus) {
+		for (nid = 0; nid < nr_node_ids; nid++)
+			free_cpumask_var(node_cpus[nid]);
+
+		kfree(node_cpus);
+	}
+
 	kfree(core_nid);
 }
 
@@ -239,7 +573,8 @@ static void ne_online_core_slots(cpumask_var_t *threads_per_core, unsigned int n
  * ne_detach_cpu_pool() - Take the CPU pool out of the driver's view.
  * @threads_per_core:	Returns the array with one cpumask per core of the pool.
  * @core_nid:		Returns the array with the NUMA node of each core slot.
- * @nr_cores:		Returns the size of both arrays.
+ * @node_cpus:		Returns the array with the pool threads of each NUMA node.
+ * @nr_cores:		Returns the size of the first two arrays.
  *
  * The caller owns the returned arrays: it onlines the CPUs and frees the
  * arrays once no reader can see the pool anymore.
@@ -247,18 +582,22 @@ static void ne_online_core_slots(cpumask_var_t *threads_per_core, unsigned int n
  * Context: Process context.
  */
 static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
-			       unsigned int *nr_cores)
+			       cpumask_var_t **node_cpus, unsigned int *nr_cores)
 {
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	*threads_per_core = ne_cpu_pool.avail_threads_per_core;
 	*core_nid = ne_cpu_pool.core_nid;
+	*node_cpus = ne_cpu_pool.node_cpus;
 	*nr_cores = ne_cpu_pool.nr_parent_vm_cores;
 
 	ne_cpu_pool.avail_threads_per_core = NULL;
 	ne_cpu_pool.core_nid = NULL;
+	ne_cpu_pool.node_cpus = NULL;
 	ne_cpu_pool.nr_parent_vm_cores = 0;
 	ne_cpu_pool.numa_node = NUMA_NO_NODE;
+	cpumask_clear(&ne_cpu_pool.total_cpus);
+	cpumask_clear(&ne_cpu_pool.used_cpus);
 
 	mutex_unlock(&ne_cpu_pool.mutex);
 }
@@ -269,7 +608,8 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
  * @cpu_pool:	The CPU pool as parsed out of the ne_cpus parameter.
  * @slots:	Returns the array with one cpumask per core of the pool.
  * @nids:	Returns the array with the NUMA node of each core slot.
- * @nr_cores:	Returns the size of both arrays.
+ * @nodes:	Returns the array with the pool threads of each NUMA node.
+ * @nr_cores:	Returns the size of the first two arrays.
  *
  * The slots preserve the CPU topology of the pool once its CPUs are offlined.
  * topology_core_id() is package-local on x86, so two cores in different
@@ -287,16 +627,19 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
  */
 static int ne_build_core_slots(const struct cpumask *cpu_pool,
 			       cpumask_var_t **slots, int **nids,
-			       unsigned int *nr_cores)
+			       cpumask_var_t **nodes, unsigned int *nr_cores)
 {
 	unsigned int cpu = 0;
 	unsigned int cpu_sibling = 0;
 	unsigned int i = 0;
 	unsigned int next_core_idx = 0;
+	unsigned int nid = 0;
 	unsigned int nr = 0;
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
+	cpumask_var_t *node_cpus = NULL;
 	cpumask_var_t processed;
+	int core_node = 0;
 	int rc = -ENOMEM;
 
 	if (!zalloc_cpumask_var(&processed, GFP_KERNEL))
@@ -319,6 +662,14 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 	if (!core_nid)
 		goto free_slots;
 
+	node_cpus = kzalloc_objs(*node_cpus, nr_node_ids);
+	if (!node_cpus)
+		goto free_slots;
+
+	for (nid = 0; nid < nr_node_ids; nid++)
+		if (!zalloc_cpumask_var(&node_cpus[nid], GFP_KERNEL))
+			goto free_slots;
+
 	for (i = 0; i < nr; i++)
 		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL))
 			goto free_slots;
@@ -337,7 +688,11 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 			cpumask_set_cpu(cpu_sibling, processed);
 		}
 
-		core_nid[next_core_idx] = cpu_to_node(cpu);
+		core_node = cpu_to_node(cpu);
+
+		core_nid[next_core_idx] = core_node;
+		cpumask_or(node_cpus[core_node], node_cpus[core_node],
+			   threads_per_core[next_core_idx]);
 
 		next_core_idx++;
 	}
@@ -346,12 +701,13 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 
 	*slots = threads_per_core;
 	*nids = core_nid;
+	*nodes = node_cpus;
 	*nr_cores = nr;
 
 	return 0;
 
 free_slots:
-	ne_free_core_slots(threads_per_core, core_nid, nr);
+	ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr);
 free_processed:
 	free_cpumask_var(processed);
 
@@ -389,6 +745,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
+	cpumask_var_t *node_cpus = NULL;
 
 	cpus_read_lock();
 
@@ -488,7 +845,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	}
 
 	rc = ne_build_core_slots(cpu_pool, &threads_per_core, &core_nid,
-				 &nr_parent_vm_cores);
+				 &node_cpus, &nr_parent_vm_cores);
 	if (rc < 0)
 		goto unlock_hotplug;
 
@@ -521,7 +878,10 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 	ne_cpu_pool.avail_threads_per_core = threads_per_core;
 	ne_cpu_pool.core_nid = core_nid;
+	ne_cpu_pool.node_cpus = node_cpus;
 	ne_cpu_pool.nr_parent_vm_cores = nr_parent_vm_cores;
+	cpumask_copy(&ne_cpu_pool.total_cpus, cpu_pool);
+	cpumask_clear(&ne_cpu_pool.used_cpus);
 	ne_cpu_pool.numa_node = numa_node;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
@@ -531,7 +891,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 online_cpus:
 	for_each_cpu(cpu, cpu_pool)
 		add_cpu(cpu);
-	ne_free_core_slots(threads_per_core, core_nid, nr_parent_vm_cores);
+	ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr_parent_vm_cores);
 
 	return rc;
 
@@ -553,16 +913,17 @@ static void ne_teardown_cpu_pool(void)
 {
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
+	cpumask_var_t *node_cpus = NULL;
 	unsigned int nr_cores = 0;
 
-	ne_detach_cpu_pool(&threads_per_core, &core_nid, &nr_cores);
+	ne_detach_cpu_pool(&threads_per_core, &core_nid, &node_cpus, &nr_cores);
 
 	if (!threads_per_core)
 		return;
 
 	ne_online_core_slots(threads_per_core, nr_cores);
 
-	ne_free_core_slots(threads_per_core, core_nid, nr_cores);
+	ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr_cores);
 }
 
 /**
@@ -601,6 +962,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	struct ne_pci_dev *ne_pci_dev = NULL;
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
+	cpumask_var_t *node_cpus = NULL;
 	unsigned int nr_cores = 0;
 	int rc = -EINVAL;
 
@@ -675,7 +1037,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	 */
 	ne_snapshot_cpu_pool(old_pool);
 
-	ne_detach_cpu_pool(&threads_per_core, &core_nid, &nr_cores);
+	ne_detach_cpu_pool(&threads_per_core, &core_nid, &node_cpus, &nr_cores);
 
 	if (ne_pci_dev)
 		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
@@ -685,7 +1047,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	if (threads_per_core) {
 		ne_online_core_slots(threads_per_core, nr_cores);
 
-		ne_free_core_slots(threads_per_core, core_nid, nr_cores);
+		ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr_cores);
 	}
 
 	rc = ne_setup_cpu_pool(cpu_pool);
@@ -868,6 +1230,9 @@ static int ne_set_enclave_threads_per_core(struct ne_enclave *ne_enclave,
 	for_each_cpu(cpu, ne_cpu_pool.avail_threads_per_core[core_id])
 		cpumask_set_cpu(cpu, ne_enclave->threads_per_core[core_id]);
 
+	cpumask_or(&ne_cpu_pool.used_cpus, &ne_cpu_pool.used_cpus,
+		   ne_cpu_pool.avail_threads_per_core[core_id]);
+
 	cpumask_clear(ne_cpu_pool.avail_threads_per_core[core_id]);
 
 	return 0;
@@ -1887,9 +2252,11 @@ static void ne_enclave_remove_all_vcpu_id_entries(struct ne_enclave *ne_enclave)
 		       ne_cpu_pool.nr_parent_vm_cores);
 
 	for (i = 0; i < nr_cores; i++)
-		for_each_cpu(cpu, ne_enclave->threads_per_core[i])
+		for_each_cpu(cpu, ne_enclave->threads_per_core[i]) {
 			/* Update the available NE CPU pool. */
 			cpumask_set_cpu(cpu, ne_cpu_pool.avail_threads_per_core[i]);
+			cpumask_clear_cpu(cpu, &ne_cpu_pool.used_cpus);
+		}
 
 	for (i = 0; i < ne_enclave->nr_parent_vm_cores; i++)
 		free_cpumask_var(ne_enclave->threads_per_core[i]);
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 23a783bab3d2f..483037061eafe 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -115,4 +115,7 @@ struct ne_devs {
 /* Nitro Enclaves (NE) data structure for keeping refs to the NE misc and PCI devices. */
 extern struct ne_devs ne_devs;
 
+int ne_cpu_pool_sysfs_init(void);
+void ne_cpu_pool_sysfs_exit(void);
+
 #endif /* _NE_MISC_DEV_H_ */
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 2ccc1bb1bf40e..e494e426972d3 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -699,8 +699,20 @@ static int ne_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	up_write(&ne_devs.lock);
 
+	rc = ne_cpu_pool_sysfs_init();
+	if (rc < 0) {
+		dev_err(&pdev->dev, "Error in cpu pool sysfs init [rc=%d]\n",
+			rc);
+
+		goto deregister_misc_dev;
+	}
+
 	return 0;
 
+deregister_misc_dev:
+	down_write(&ne_devs.lock);
+	ne_pci_dev_detach_enclaves(ne_pci_dev);
+	misc_deregister(ne_devs.ne_misc_dev);
 disable_ne_pci_dev:
 	ne_devs.ne_pci_dev = NULL;
 unlock_ne_devs:
@@ -731,6 +743,8 @@ static void ne_pci_remove(struct pci_dev *pdev)
 {
 	struct ne_pci_dev *ne_pci_dev = pci_get_drvdata(pdev);
 
+	ne_cpu_pool_sysfs_exit();
+
 	down_write(&ne_devs.lock);
 
 	ne_pci_dev_detach_enclaves(ne_pci_dev);
@@ -769,6 +783,8 @@ static void ne_pci_shutdown(struct pci_dev *pdev)
 	if (!ne_pci_dev)
 		return;
 
+	ne_cpu_pool_sysfs_exit();
+
 	down_write(&ne_devs.lock);
 
 	ne_pci_dev_detach_enclaves(ne_pci_dev);
-- 
2.47.1


