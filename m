Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5FC13606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YrCpSBxU
Received: by kanga.kvack.org (Postfix)
	id 79F616B05C8; Wed, 16 Dec 2026 05:08:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 74FC86B05D2; Wed, 16 Dec 2026 05:08:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 665976B05D3; Wed, 16 Dec 2026 05:08:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 303366B05C8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:08:42 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9DCEE809A8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:08:41 +0000 (UTC)
X-FDA: 85549422042.22.7C05114
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	by imf07.hostedemail.com (Postfix) with ESMTP id 436B040002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:08:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YrCpSBxU;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf07.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 50.112.246.219 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797415719;
	b=siqLEQsZsawxgwTjZZIey2Zyn2M2q/LhoFqOerQl1tn6Ex0GMsuZ7ZtSLZ25ZedOONLTN+
	4eZ1fQdOnAh8zrYyeREC5ZE9n2Pg1mjN6YY7SdbAa9S7ye/zMMJV4/M2lnY5CLCzXx++Ki
	0TQhXHvQ2h7x22hSa0EGRR23UHwTO3I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797415719;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1OctvE6qb3WdNV8G4DKpXavLdGZl5FcKuO7OLl3Fnik=;
	b=nXf3xvZhRtE9fp8cIw4vc8+LUnkwgGUu2lKI+cv8V5lNmzQDTsF5yTDAsjbS/6wzLNxbUE
	5IKsaZmnj2Pt7HXm3+wgwJkrjtaSVa3+gGhbdmIFhDWmsr1RhBT9YAjDc7u1Eg3zQ3kd5z
	Ja9ZdpFfivvNX2IE6qF7+wKFOmxATSw=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=amazon.com header.s=amazoncorp2 header.b=YrCpSBxU;
	dmarc=pass (policy=quarantine) header.from=amazon.com;
	spf=pass (imf07.hostedemail.com: domain of "prvs=8037e1a14=graf@amazon.de" designates 50.112.246.219 as permitted sender) smtp.mailfrom="prvs=8037e1a14=graf@amazon.de"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415719; x=1828951719;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=1OctvE6qb3WdNV8G4DKpXavLdGZl5FcKuO7OLl3Fnik=;
  b=YrCpSBxUhK5cIgFVX0OqQwxH5duXADhECPpoLDW5UI2ZJxT5GqbIZ2zC
   j+cpLl/sg9JALdzWRqbXFeqWaDoXK9Ct3+52oiQfTkB+u+oQ9Oy7RImOb
   8KmziVnwI1xGhC4+pvprhCZkeyZgn/iTWxVWh4S2Lxx0RmVRVS/djLL8O
   hDaN+31S42k53KGH1Rl40467Gb6fKac48dl8HG8UKUH8JCg3CFUth/JDw
   YS55YHrqrcBc9uADji/bS0JIl8Y/7AXAVe9tUcZBEEGpjRoOSqQmv0LcS
   hHLGeWefhXFknpkB+hk7u3PN9siiHqKADy+xebpL8Zd85ZksbMrPEzfrg
   A==;
X-CSE-ConnectionGUID: bEaITex8TL+T4U8YjvgvUQ==
X-CSE-MsgGUID: KIIjS8MzQheGrXjzr9NEBA==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36943952"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:08:38 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:14635]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 06d3f1e4-6de7-4e86-be3b-773cde62401f; Wed, 16 Dec 2026 10:08:37 +0000 (UTC)
X-Farcaster-Flow-ID: 06d3f1e4-6de7-4e86-be3b-773cde62401f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:08:37 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:08:33 +0000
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
Subject: [PATCH v2 22/40] nitro_enclaves: Expose slot pool state under sysfs
Date: Wed, 16 Dec 2026 09:54:58 +0000
Message-ID: <051de8133bf8a687c842d6d5a6d9246cca073fc1.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xfhap4x8zbcx99cma4bcd53k5pt1eg3p
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 436B040002
X-HE-Tag: 1797415719-507559
X-HE-Meta: U2FsdGVkX192WFtww4ugEbogm7Hqbdz+OoWtDRxXHXc6F5oHBpMZZrGAYAXhKJzdTLs7rOsGwpFyrrHNHIqPGtdFld04ay4QqlhKaS3Mr5ni1LZZ6FunNxRSaeH9lDBKfoJMO1hD4rFGOibJGZwfJVHxpbeMvxbeq/CQkmkpBvySHhcM4bk3fcv8t/MAjNq9Wlj/zP/PGDzsY59FTD5RH/pH5YdTgJpVjHjtaaLHyI7bR5HwqbwG3JpxOu7GXPDDF/+fgIZin9YkEt8+DIa/daQyHu+PVdSjnCr0QU5/dR37AM1vzB5lGNQUArzqDf4RRIVFSJAb3WZrS4M4VeJTQa1ygh0RrLISSKVoKexvglQK6nDNDTW0S42ofHjmIeJ4/kTpvLxWb90/9x4R7RK8JwXhmAIzAhLZys9+sVEe6U8ZMMlqSyqZOPkGj392Rpg1QeqikvgQ1PvxmjgOr0Fs5strEDGjCYuGyIOQDXNb/UqRhpiarMN6izhXsR4BlrPEs2oHgAIELG1ItS1H28f+D1UbfWXj67lE95tpc2YEibFYcWESUznDkhBXw0DGkxZgysC52Tjmcry+0O5iFfHmXvd0QhCwrbFMKb63I9xvpyp7d9wUQERu33hibBXDaRA+VJzNHWJZMX9b7Kb+nNzqX6jKsMpQZDaSzC1cUi6OaBXTHFUVzFpVZcWeAtEitIBBCZ1FNHyYeZFx1cGHWIhRGSziEUUkO11fl6hTic5BUu9TPFHcV+Zx2hdSd5DivAgY0mTmtokjRf+QGa5VPKTW1TwvJhB+s8RmUnnzvlvfoObZQjYqSrAaN/EPepy/tJwQW6Ak8/Lnoiy3PoZEF1WQP6dPpMYm0NVHm1gaos+4lFc92fp8DMTEeYltre1x43Lb0cPZCFtXSSP3tUN6bQehg4LEs3jaDRcxqKmF1u39agF6YS6czUUge/tCPJpROhYgARY/A2mtRX5yUgPeU32
 byF9lHs7
 uIhyM82v7sYYTaB8rr59UoP+NFwYnR7Akj9kySJzpIpovlugKrfNgMdUgJU5uMIGE8Bea+dZZH7i6uSRr/cW/jttglZUa9Pi946rfs1n6ojpEs2y02Pmo81mweU3RUz62HcaN9Wa8+D8UFIF4QRq1ZXFmsI19mX6BGwMBSaXQqPQSV+u7sfYHbDKVUf9dzKn/Ze9g5IVgQodMvQUM7ghYZA8wDI4lMHiflBL4vZ/UXdStDF/QXs9EW2ZQ4csQnBhpOnDnTrikHWSQE2m6Qb7Urxei62IXn3VXIriP+mIBTtqIurij+DojsOwmTC0ePG5cvSQfumMmIW2J9CZmk/Quo8LG1D7TVXhsKzwcKlAUg760Wr9msr121XT55aS8fnmSHGtONL8HGZKKU/CFk3ZuP+/zvffGYQFfLI3xcUWaoLS41+giVGxMSLKoBR/ZSw+YFdTXxyVZE4LLMRon+bkvTn2iAgjz2V3CwNEj9zhlIQfg95bsrmktXZB+uC4GrTvJBazl+frC0HYHyxfDNo93/e3SRZgo3UGY/WuSeG+/Rxf2hfD3HU4xwlUVdMuWFR7o7AuZkEIzjxgJf28xg0OpLOZ3YSm5JxpiFIVJCXHdAuFxkL7HARYEnUrB6cv0WANmkIH39rf8heRVE3y4kYnby+OhiuzlvE8srjMW0uDip39+ZiQyAUMH06zkLTBZryXFm7FhdU2U16tcQivxZr/03vs09RVt8OcpPX1/bkEwQFYdkIQBc5gp7/BrcouaoTGrX/lCEh16hzwtwRKKln4J7+V/+0mwO0ar7j7P8hiN8RbLpOCWUwOBgLhA3MUAMleY22vFL+hjmvY/K+f359Dk17wMh9w0z8CeSebh8zTylK3ELaggNxLFxK3BGbswXqeKTm1jl5LZbdFVS0RIidWHu6sxt91vLbzk4fbJM3RnvRjUg2O1h2/L1NzwrhOZalip8+7z1MKwIFNT1DEA06l5UmrJvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An operator who wants a host to run more sandboxes needs to see how many
slots the slot pool has and what was donated to it, and to grow it.

Report the pool size, donations and limits in sysfs under slot_pool/ on
the misc device.

Writes to the limit allow an admin to increase the pool size. Pools are
increase only. To reduce the pool donation, you need to unload the driver.

Reading the limit sends a command to the device, so only root can read
or write it, and the directory only exists on a device with a slot pool.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Hide slot_pool on a device without a slot pool
  - Make limit root only, since a read sends the device a command
  - Hide base_size on a device without the vendor capability

 .../sysfs-devices-virtual-misc-nitro_enclaves | 159 ++++++++++++++
 Documentation/virt/ne_overview.rst            |   9 +
 drivers/virt/nitro_enclaves/ne_misc_dev.c     |   6 +
 drivers/virt/nitro_enclaves/ne_pci_dev.c      | 202 +++++++++++++++++-
 drivers/virt/nitro_enclaves/ne_pci_dev.h      |   3 +
 5 files changed, 378 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
index c549364353186..7e70ec25151aa 100644
--- a/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
+++ b/Documentation/ABI/testing/sysfs-devices-virtual-misc-nitro_enclaves
@@ -74,3 +74,162 @@ Description:
 		The directories appear once the device has been probed and the
 		misc device registered, so a reader that opens the misc device
 		the moment it appears can find cpu_pool empty.
+
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/max
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/granularity
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/base_size
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/base_donated
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/gran_donated
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	aws-nitro-enclaves-devel@amazon.com
+Description:
+		Read-only. One value each, describing the memory the driver
+		donated to the device's slot pool. A device that keeps its slot
+		descriptors itself asks for no donation and reports max as 0,
+		and then the driver creates no slot_pool directory at all.
+		The files are:
+
+		max
+			highest number of slots the device lets the pool hold,
+			as the device reports it. The driver takes it as 0,
+			and creates no directory, in three cases that it does
+			not tell apart: the device asks for no
+			donation, the device publishes no vendor capability so
+			the register was never read, or the driver turned down
+			the donation geometry the device reported. Only the
+			last of those names itself, in a dev_dbg() carrying
+			the size and alignment that were refused
+
+		granularity
+			size in bytes of one donation to the record pool, or 0
+			where the driver turned the geometry the device reported
+			down
+
+		base_size
+			size in bytes the device asks for as its base donation
+
+		base_donated
+			1 where the base donation was made, 0 where it was not.
+			The pool takes one base donation and no more
+
+		gran_donated
+			how many donations of granularity bytes were made to the
+			record pool. Probe makes one and a write to limit makes
+			the rest
+
+		A donation is drawn from the CMA area of the node the driver
+		asks first and, where that area cannot serve it, from the CMA
+		area of each other node that has memory in turn. It fails when
+		none of them can serve it. Comparing base_size and granularity
+		against base_donated and gran_donated says whether a larger
+		reservation would have changed the outcome.
+
+		These files change while the device is bound, because a write
+		to limit donates. A read takes the enclaves list mutex, which
+		is the mutex a donation and the release of the whole pool take,
+		so a read sees the pool between donations rather than part way
+		through one, and it can wait for a donation, an enclave or a
+		write to limit to finish. -ENODEV says the driver has no device
+		to describe.
+
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/limit
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	aws-nitro-enclaves-devel@amazon.com
+Description:
+		How many enclaves the device can hold on the memory it has
+		now, and the file to write to give it more. Only root can read
+		or write it, because a read sends the device a command.
+
+		The device counts each of its two pools in slots and an
+		enclave needs one in both, one for the record the device keeps
+		of it and one for the memory it runs on, so a read reports
+		whichever pool carries fewer. That is the number of enclaves
+		that can exist at once. It does not count the enclaves that
+		already do, so no difference between this file and max or
+		in_use is a count of the enclaves still to be had; whether one
+		can be had is what asking for it answers.
+
+		Writing a number that is no larger than max and no smaller
+		than the number read donates memory to whichever pool carries
+		fewer, one donation at a time, until both carry that many.
+		Writing the number already read donates nothing and succeeds.
+
+		A write that fails part-way neither reverts nor completes: the
+		driver cannot take a slot pool donation the device accepted
+		back one run at a time, so the pool stays at whatever size it
+		reached, and reading the file back reports that size. Each
+		individual donation is all-or-nothing, so a failed write never
+		leaves a run half given: what it leaves is fewer slots than
+		were asked for. The write returns the error the donation
+		failed with, and retrying carries on from where it stopped
+		rather than starting again.
+
+		A write can be refused with:
+
+		-EINVAL
+			the number is larger than max, or is not a number
+
+		-ERANGE
+			the number does not fit
+
+		-EOPNOTSUPP
+			the number is smaller than the number read, or the
+			device takes no donation. The device is never told to
+			give a slot's worth of memory back, so the pools do not
+			shrink
+
+		-ENOSPC
+			the device took a donation into each pool that was
+			behind and raised neither, or it reports a pool is at
+			its ceiling, so no further donation can raise the
+			number
+
+		-ENOMEM
+			no node's CMA area could serve a run to donate
+
+		-ENODEV
+			the driver has no device to describe
+
+		-EAGAIN
+			the device kept asking for a donation to be sent again
+
+		-ETIMEDOUT
+			the device did not answer a donation. It may hold the
+			memory that donation offered
+
+		-EINTR
+			a fatal signal arrived while donated memory was being
+			cleared
+
+		The device may answer a donation with any of its own errors,
+		and a write passes that through as well.
+
+		A read asks the device rather than reading a register, so it
+		can fail for the same reasons a write can. Both a read and a
+		write take the enclaves list mutex, and a write holds it for
+		every donation it makes, so no enclave can be created or
+		released while one is growing the pool, and a read waits for
+		it to finish.
+
+What:		/sys/devices/virtual/misc/nitro_enclaves/slot_pool/in_use
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	aws-nitro-enclaves-devel@amazon.com
+Description:
+		Read-only. How many enclaves hold a slot now. An enclave holds
+		one from the moment the device allocates it until the device
+		frees it. That is normally when the enclave's file descriptor
+		is closed. Where the device turns the free down, the enclave
+		keeps its slot, its memory and its CPU threads for good, and
+		the driver sends the device no further command.
+
+		in_use is not a capacity. Nothing here or in max or limit can
+		be subtracted to give the slots a new enclave can have; the
+		device answers that when it is asked for one, and it can refuse
+		while in_use reads 0.
+
+		A read takes the enclaves list mutex, so it can wait for an
+		enclave to be created or released and for a write to limit to
+		finish.
diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 16d6b4a2771c7..ba030cde59989 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -242,6 +242,15 @@ in the pool is read by the device alone. Probing carries on when a donation
 fails, with a warning naming the error. The memory pool starts at the number of
 slots the device backs without a donation.
 
+slot_pool/limit is what a parent grows the pools with. It reads the number of
+enclaves the two carry now, and writing a larger number donates to whichever
+one carries fewer, a donation at a time, until both carry that many. A slot
+pool donation the device has taken is the device's until the whole pool goes
+back, so a write that fails part way leaves what it donated before the failure
+in place and the number the file reads afterwards is where it stopped. Writing
+a smaller number is refused: the device is told about memory it may put records
+or enclaves in, and it is never told to give a slot's worth of that back.
+
 The device holds every donated page until it is told to let go, so the driver
 takes the whole pool back when a probe fails after donating, when it is unbound
 and when the machine shuts down, and the pages reach the allocator only after
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 8e4666d154613..d835fb9ef07bb 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -429,11 +429,17 @@ static const struct attribute_group ne_cpu_pool_node_group = {
 static struct kobject *ne_cpu_pool_kobj;
 static struct kobject **ne_cpu_pool_node_kobj;
 
+static const struct attribute_group *ne_groups[] = {
+	&ne_slot_pool_group,
+	NULL,
+};
+
 static struct miscdevice ne_misc_dev = {
 	.minor	= MISC_DYNAMIC_MINOR,
 	.name	= "nitro_enclaves",
 	.fops	= &ne_fops,
 	.mode	= 0660,
+	.groups	= ne_groups,
 };
 
 struct ne_devs ne_devs = {
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitro_enclaves/ne_pci_dev.c
index 3c16c0b7811f7..d2dbad05a6ee8 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
@@ -13,6 +13,7 @@
 #include <linux/err.h>
 #include <linux/iopoll.h>
 #include <linux/jiffies.h>
+#include <linux/kstrtox.h>
 #include <linux/list.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
@@ -862,7 +863,8 @@ static int ne_slot_pool_donate_base(struct pci_dev *pdev)
  *
  * A donation raises the number of slots the pool has room for, up to the
  * ceiling the device reports, and a pool that has reached that ceiling takes no
- * further donation.
+ * further donation. The pool takes as many of these as the device will
+ * hold. Probe makes one and a write to slot_pool/limit makes the rest.
  *
  * Context: Process context. This function is called with the enclaves list
  *	    mutex held.
@@ -1360,6 +1362,204 @@ static void ne_slot_pool_release(struct pci_dev *pdev)
 	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
 }
 
+/**
+ * ne_slot_pool_in_use() - Count the enclaves holding a slot.
+ * @ne_pci_dev:	Device whose enclaves to count.
+ *
+ * An enclave holds one slot from the moment the device allocates it until the
+ * device frees it, so the enclaves the driver has a record of are the slots
+ * in use, including those whose slot the device did not free when their file
+ * was closed.
+ *
+ * Context: Process context. This function is called with the enclaves list
+ *	    mutex held.
+ * Return: Number of enclaves holding a slot.
+ */
+static unsigned int ne_slot_pool_in_use(struct ne_pci_dev *ne_pci_dev)
+{
+	struct ne_enclave *ne_enclave;
+	unsigned int n = 0;
+
+	list_for_each_entry(ne_enclave, &ne_pci_dev->enclaves_list,
+			    enclave_list_entry)
+		n++;
+
+	return n;
+}
+
+/*
+ * slot_pool/ sysfs group on the Nitro Enclaves misc device: report what the
+ * driver donated to the device's slot pool, what the device asked for, and how
+ * many enclaves the pools carry.
+ *
+ *   /sys/devices/virtual/misc/nitro_enclaves/slot_pool/
+ *
+ * The device counts each of its two pools in slots and an enclave needs one in
+ * both, so the number of enclaves that can exist is whichever pool carries
+ * fewer, and limit reports that number rather than either pool's own. Writing
+ * limit donates to the pool that is behind until both carry what was asked
+ * for. The other files say what was donated, how large the runs the device
+ * asked for were and which allocator served them, which is what an operator
+ * needs to decide whether a larger CMA reservation would have changed the
+ * outcome. A device that keeps its slot descriptors itself asks for nothing
+ * and reports max as 0, and then the group is not created at all, so nothing
+ * here sends a command to a device that does not know it. limit is root only,
+ * because even its read sends the device a command.
+ *
+ * Every file here takes the enclaves list mutex, and so does every donation
+ * and ne_slot_pool_release(), so a read sees the pool between donations and
+ * never part way through one, and a read during teardown sees it whole or
+ * gone. Reads and writes land only between misc_register() and
+ * misc_deregister(), and neither sits inside a region that mutex covers, so a
+ * read waits on a donation, a write or an enclave and never on a teardown that
+ * is waiting on the read. base_size is a device register and the mutex says
+ * nothing about the device, so it is what the device reports at the moment of
+ * the read. A read answers -ENODEV where no device is bound.
+ */
+
+#define NE_SLOT_POOL_ATTR(_name, _fmt, _expr)					\
+static ssize_t _name##_show(struct device *dev,					\
+			    struct device_attribute *attr, char *buf)		\
+{										\
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;			\
+	ssize_t n;								\
+										\
+	if (!ne_pci_dev)							\
+		return -ENODEV;							\
+										\
+	n = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);			\
+	if (n)									\
+		return n;							\
+										\
+	n = sysfs_emit(buf, _fmt "\n", _expr);					\
+	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);				\
+										\
+	return n;								\
+}										\
+static DEVICE_ATTR_RO(_name)
+
+NE_SLOT_POOL_ATTR(max, "%u", ne_pci_dev->slot_pool_max);
+NE_SLOT_POOL_ATTR(granularity, "%u", ne_pci_dev->slot_pool_gran);
+NE_SLOT_POOL_ATTR(base_size, "%u",
+		  ioread32(ne_pci_dev->iomem_base + NE_SLOT_POOL_BASE_SIZE));
+NE_SLOT_POOL_ATTR(base_donated, "%d", !!ne_pci_dev->slot_pool_base_page);
+NE_SLOT_POOL_ATTR(gran_donated, "%u", ne_pci_dev->slot_pool_meta_nr);
+NE_SLOT_POOL_ATTR(in_use, "%u", ne_slot_pool_in_use(ne_pci_dev));
+
+#undef NE_SLOT_POOL_ATTR
+
+/*
+ * limit is hand-written rather than generated: its read issues a command that
+ * can fail, which the macro's single expression has no way to return, and it
+ * is the only file in the group that is written.
+ */
+static ssize_t limit_show(struct device *dev, struct device_attribute *attr,
+			  char *buf)
+{
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+	struct ne_pci_dev_cmd_reply cmd_reply = {};
+	ssize_t rc;
+
+	if (!ne_pci_dev)
+		return -ENODEV;
+
+	rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+	if (rc)
+		return rc;
+
+	rc = ne_slot_pool_limits(ne_pci_dev->pdev, &cmd_reply);
+	if (rc >= 0)
+		rc = sysfs_emit(buf, "%u\n",
+				ne_slot_pool_effective_limit(&cmd_reply));
+
+	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+
+	return rc;
+}
+
+static ssize_t limit_store(struct device *dev, struct device_attribute *attr,
+			   const char *buf, size_t count)
+{
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+	struct ne_pci_dev_cmd_reply cmd_reply = {};
+	u16 target;
+	ssize_t rc;
+
+	if (!ne_pci_dev)
+		return -ENODEV;
+
+	rc = kstrtou16(buf, 0, &target);
+	if (rc < 0)
+		return rc;
+
+	rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+	if (rc)
+		return rc;
+
+	rc = ne_slot_pool_limits(ne_pci_dev->pdev, &cmd_reply);
+	if (rc < 0)
+		goto unlock;
+
+	if (target < ne_slot_pool_effective_limit(&cmd_reply)) {
+		rc = -EOPNOTSUPP;
+		goto unlock;
+	}
+
+	rc = ne_slot_pool_grow(ne_pci_dev->pdev, target);
+	if (rc < 0)
+		goto unlock;
+
+	rc = count;
+unlock:
+	mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+
+	return rc;
+}
+static DEVICE_ATTR_ADMIN_RW(limit);
+
+static struct attribute *ne_slot_pool_attrs[] = {
+	&dev_attr_max.attr,
+	&dev_attr_limit.attr,
+	&dev_attr_granularity.attr,
+	&dev_attr_base_size.attr,
+	&dev_attr_base_donated.attr,
+	&dev_attr_gran_donated.attr,
+	&dev_attr_in_use.attr,
+	NULL,
+};
+
+/*
+ * Visibility is evaluated when the misc device registers, which probe does
+ * only after it has read the slot pool geometry. A device without the vendor
+ * capability reports max as 0, so it has no group, and base_size is a register
+ * with no defined value on such a device.
+ */
+static bool ne_slot_pool_group_visible(struct kobject *kobj)
+{
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+
+	return ne_pci_dev && ne_pci_dev->slot_pool_max;
+}
+
+static umode_t ne_slot_pool_attr_visible(struct kobject *kobj,
+					 struct attribute *attr, int n)
+{
+	struct ne_pci_dev *ne_pci_dev = ne_devs.ne_pci_dev;
+
+	if (attr == &dev_attr_base_size.attr && !ne_pci_dev->has_vendor_cap)
+		return 0;
+
+	return attr->mode;
+}
+
+DEFINE_SYSFS_GROUP_VISIBLE(ne_slot_pool);
+
+const struct attribute_group ne_slot_pool_group = {
+	.name		= "slot_pool",
+	.attrs		= ne_slot_pool_attrs,
+	.is_visible	= SYSFS_GROUP_VISIBLE(ne_slot_pool),
+};
+
 /**
  * ne_pci_probe() - Probe function for the NE PCI device.
  * @pdev:	PCI device to match with the NE PCI driver.
diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index fe9d473a47444..f43a89810117d 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -621,4 +621,7 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_dev_cmd_type cmd_type,
 /* Nitro Enclaves (NE) PCI device driver */
 extern struct pci_driver ne_pci_driver;
 
+/* slot_pool/ sysfs group on the NE misc device */
+extern const struct attribute_group ne_slot_pool_group;
+
 #endif /* _NE_PCI_DEV_H_ */
-- 
2.47.1


