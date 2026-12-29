Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A552B606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=2OYCDzqd
Received: by kanga.kvack.org (Postfix)
	id 9F0096B05B4; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99FDA6B05B5; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B6376B05B6; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 60C836B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C40001605D1
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:36:40 +0000 (UTC)
X-FDA: 85596062160.06.AED8900
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf01.hostedemail.com (Postfix) with ESMTP id AC9E640009
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:36:38 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=2OYCDzqd;
	spf=pass (imf01.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798526198;
	b=SW2DTH9ktX/tYWLh+IKOqTucPTMZB5Eaoh+5F0R57omVyiByPkAvFZT8QXUKH0ayTBCL3v
	lrH6YuC7e54fmrMusEqDB+6ry3xuHLRQUD0e7NMGr+x6B3LC3Oj4EPGTxs/Fe5MXvL/EQE
	oqavGF4o8YvgIXzf0FEHZFdN42RVA9U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798526198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=QZqQnCJpSkyn0wh6BXqA/ZdjcZpoyZD27j4i4nd+RNE=;
	b=jOEqWgq8uBY33Ue9WUaLhNlYN8AbWoj2ryAR91sAE2DwwRVhIk/XZJ/D15nq0RcVRWbxFC
	ITcVu59KNFF66L/tEMR6xnp8k4YKOraZLnTle5SNvUdIGVGwAs1LiZLgBKMq6dT4YonLsE
	eir8xBDkS2NYmB1M2EwBDLkvcmk1iiw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=2OYCDzqd;
	spf=pass (imf01.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT2DW0R1462954;
	Tue, 29 Dec 2026 06:36:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=corp-2026-11-19; bh=QZqQnCJpSkyn0wh6BXqA/ZdjcZpoy
	ZD27j4i4nd+RNE=; b=2OYCDzqdV4X8d42RWTkBKWSk0mXwtZdbE/lstgeqNQTdR
	POnNxQG9d5Ocv79V6p40i5578My3YTHbQUSnWEduudiEKCQCtaKzI7zLSo+3sLzP
	SB3NNo01P7/E59q2UB6GPrT15RpvYCjlCwGBPkIBgOr98XLKsmi6LMw4cuS37oQ0
	koN38KrmJwSqkI9mtHTOW51HMI980njV03xkenRW6KNtHSadq+OISKMb2TyEiIFE
	TNm9vdx0DZH86vuSe6HTCSFyu0vzb6xG/0IfjXcznHp5X5UgAoQLD3uwk3yEnUBW
	/6HUOApPq/Xfb9qTyxm9eyyaE5ife94bH405kiYmA==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7aa5j-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:06 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJsU4114654;
	Tue, 29 Dec 2026 06:36:06 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-1;
	Tue, 29 Dec 2026 06:36:05 +0000 (GMT)
From: Partha Satapathy <partha.satapathy@oracle.com>
To: Partha Sarathi Satapathy <partha.satapathy@oracle.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        David Hildenbrand <david@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] ACPI: prevent memory onlining during dock undock
Date: Tue, 29 Dec 2026 06:36:01 +0000
Message-ID: <20261229063605.3697802-1-partha.satapathy@oracle.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=50 phishscore=0 mlxlogscore=999 lowpriorityscore=50 suspectscore=0
 malwarescore=0 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612290025
X-Proofpoint-ORIG-GUID: LPoezPsAD8ru1Jta0wmTMs6WMksA_GM0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX85u4vw/3ck7e
 cWyQK+13VKlM/wvUxkOuzpDzoj3JBomI+58V0QaFxbZpdYQteAhNlchGEYONSPkTjRh48CAXXl4
 e1EaZQ0Q+ppKiGWQ8whMzLpyAjVTSz+pjGLlFKRnUARyafhAxjQYPMLdmOOolTVJ/J+zdDXGvlW
 Pt/HXBAQv400goxg1wjSIFa7lk4kDCqD3MU6bz2OSrIec4CaAf1Xf7tW0l7NA6gIbms3/ALZI/F
 0pBmhpTc6U9KbE3QQeOErBXhBCjELIoyJXjdO2m7tYHwvEyN+VrYb+fyBt4Z5y2Ct3XYqGqGN0a
 8MbeaQuXNgR0o6Ws+IwmHFXu7VqOI4nGZ8lCfC3pS67EXaz5VsDgqEqZk+TOkeJlAJ173m/s/QP
 RwFTIoBlLBaThIQAeXGmh9MOvbG22wWXPbsyBVeiHvtAmHknqdhy8xuKSWPl1rcmHfnApXiWGXS
 +RbJtDvvo206NkNbeEXHl9D1uRrnJdogeN2uGZE0=
X-Proofpoint-GUID: LPoezPsAD8ru1Jta0wmTMs6WMksA_GM0
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b3354d7 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=l8MqAr6YThurxnnLxRUA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX5i8m86lcNVFY
 24Opc+yrn3S/grgKuo8zMxJum3zsVgGa3jISTlCtILswngI088uTtONodCQx9KHB1zHpTvQdFyO
 QvfH4q+wVY/L0zqsmJlHbLGsNByaOLbLWAsUJ+U221thyJWPk7f2
X-Rspam-User:
X-Rspamd-Queue-Id: AC9E640009
X-Rspamd-Server: rspam03
X-Stat-Signature: aa9ypj5nqo76tcz6gz8qtkxg6uopzs7k
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798526198-21195
X-HE-Meta: U2FsdGVkX1/yTIITDE7jLiWhufu0O+pv9UUWgH/Ml9+mrtT6M6XoicmCLgnMn3DA9TeynaGbW83JPMGJntZi9w2cbrjUEHUIUQyCf6+zeUVxGPRignCApbLSO5y9v2GkqJmb8b197uzdgIvhMtSl9X7tT7vug9WKtZadYB3p1YNgpo9Amy27sZ1zk0kxWKQv7Ha68d6ix6u/DdabHVFn4lqv6/0uSg5IWNZj2nUDda8N0R04SfgpGr0K6XSx5OtloFfpMpVQt8iDiF5sHOuBvpee3+D5v6iU14BmqNv4KEeTQoRh7bWhr61TL+fTwuw3djRCxrlSZdGtD4gOSEnf5PX+MlP65h4FiR/HmKfqvq5rqGAkOg+vH5saa6uJK3LKxyulEGlFkGjF52XE3n4bT4gsZL5qXH9v2cZW5oL7zgjti+Fy5N5WizG3rN26rDpMEZ54bJMjpIqiEhuPANMH90eIZTgCRdLKUSt/p7OBmbpOn1Af2Fv1fSL2h1yT9s0564jm53ZYwb8Pc3mUSnoiF8dGZgUnCcKYbIgbk495toc3YcboJniuP50iDrMO8F6Y02myLJt84WH+2A24iIRNdlBY/7K+Kv3LKiY7lZsehwGBxisSCK1LLk18i+M2G7StEehSOL9oDtldFimFQ4XHx/99gzt6b8W+zxgf8cfUu3HjGtOQvFCkFfczi88XEBOEzq9hDEvR1xsSGJ7Kym+njWIAhajbvJXz/uO3Pkxu3na66j5ahdmuBfv1TT/eHC4Q+eKFqCjsft76w+6dBz5kPg1dHzaN1mCK33Ha3j7xS7TuuRnCCpz8pYAWvH0FAoXq1PQkVHVFknxl8KETlkbbHJl9XCXwqDRwHgLZWQCxZU5GmRcnZ9eAJV3fyLnE5uP79uVBku7+r+7Mi3qho1OybJqjn7u7sleD91ethE59wEULDJLvcsXqWQsctET1pWIAt7RzqE+hrX6dcVuYfyz
 Es06BESN
 /gXVnQ7ngzBVIloPogWh38OTX8x6HAuhq+z/LwXyE36YavQ7VxFI32Nb6ephfCz/4CaJcaba62B6vAmy97SuJg7EDo/4dEj7PbrEMk7t9+3fTqt0Q/meTk5OpsDg+GOoJpOdxtUuIRMYDJ/2PkXrsebBure0nnzodK1aaYshgRJ7OyBL5zVbEpZuVz/m3bLqklWRV7DRQcayQy1LIFiXgWz+Xx47HXjQ13Z/BnyNdRgmaUqaQ09DKirmq2skJteB90CWBILnUPESeS+mHwgxAEpZ7asu90WG2aEfQN024SycqysAM2G9/2Nlwyjs8/YAxsTkrmmZUGZD3WSryz0kjMrDn/Md6DRZ2kIR765nl9FdstOUkFl2SV9Xpv3DwpmSXgksDahvTvsSs7/2w5YvL0NorY8EqY50nyQkcgPDb9+G19jY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

Hi,

This series fixes an ACPI dock-eject versus memory-onlining race.  A dock
may have an ACPI memory device as a dependent device through _EJD.  The
dock sysfs undock path directly calls acpi_bus_trim(), bypassing the
device_hotplug_lock taken by memory block online/offline operations.

Consequently, a write of "online" to memoryN/state can overlap the removal
of the same range by acpi_memory_device_remove() and __remove_memory().
The overlap corrupted the buddy allocator's per-CPU free-page list and
subsequently crashed in __list_del_entry_valid_or_report().  It can also
produce an ABBA deadlock: the online path holds the memory block device lock
while waiting for mem_hotplug_lock, while removal holds mem_hotplug_lock and
waits for the memory block device lock.

Patch 1 adds a per-memory-block removal reservation.  Patch 2 provides an
ACPI memory helper that reserves blocks only for a subtree that dock removal
will trim completely, with rollback for partial preparation.  Patch 3 calls
that helper before dock removal callbacks run.  The reservation rejects later
online or offline writes with -EBUSY.  The dock keeps acpi_scan_lock
throughout removal, but never holds device_hotplug_lock across arbitrary
driver teardown, so a dependent driver such as virtio-mem can call
remove_memory() safely.  Patch 4 adds a safe, opt-in test for the
online-memory rejection invariant.

The issue was reproduced on Oracle Linux UEK 5.15, 6.12, and a v6.19-rc8
test kernel using the disposable QEMU fixture below.

Reproducer
==========

This is a QEMU-only test.  Do not use the AML table, guest script, or
undock operation on physical hardware.

1. Build and inject a supplemental ACPI table
---------------------------------------------

The following ASL defines a dock (DCK0) and marks the QEMU memory device
MP00 as dock-dependent using _EJD:

  DefinitionBlock ("", "SSDT", 2, "TEST", "MEMDOCK", 0x00000001)
  {
      External (_SB_.MHPC.MP00, DeviceObj)
      Scope (\_SB)
      {
          Device (DCK0)
          {
              Name (_HID, EisaId ("PNP0C15"))
              Name (_UID, Zero)
              Name (PRES, One)
              Method (_STA, 0, Serialized)
              {
                  If (PRES) { Return (0x0F) }
                  Return (Zero)
              }
              Method (_DCK, 1, Serialized)
              {
                  PRES = Arg0
                  Return (One)
              }
              Method (_EJ0, 1, Serialized)
              {
                  PRES = Zero
              }
          }
      }
      Scope (\_SB.MHPC.MP00)
      {
          Name (_EJD, "\\_SB.DCK0")
      }
  }

Compile it with `iasl -tc dock.dsl`, then inject `dock.aml`:

  <qemu:commandline>
    <qemu:arg value='-acpitable'/>
    <qemu:arg value='file=/var/lib/libvirt/images/dock.aml'/>
  </qemu:commandline>

2. Use a 4 GiB base guest and attach a 128 GiB QEMU DIMM
---------------------------------------------------------

  <maxMemory slots='1' unit='KiB'>138412032</maxMemory>
  <memory unit='KiB'>4194304</memory>
  <currentMemory unit='KiB'>4194304</currentMemory>

Attach this live DIMM:

  <memory model='dimm'>
    <target>
      <size unit='KiB'>134217728</size>
      <node>0</node>
    </target>
    <alias name='dimm0'/>
    <address type='dimm' slot='0' base='0x180000000'/>
  </memory>

  virsh attach-device pssTestVm1 dimm.xml --live

QEMU exposes the DIMM as MP00 (PNP0C80:00).  On this setup it supplied
1024 memory blocks, memory48 through memory1071, with 128 MiB blocks.

3. Race the guest operations
----------------------------

Boot with `memhp_default_state=offline`.  The guest reproducer finds MP00's
physical_node* links, offlines all its blocks, then starts concurrently:

  # Child 1
  printf 'online\n' > /sys/devices/system/memory/memory48/state

  # Child 2
  printf '1\n' > /sys/devices/platform/dock.0/undock

In the test guest:

  ./guest-dock-race.sh prepare
  ./guest-dock-race.sh race

Before the fix, the resulting crash was typically detected later by an
allocator user:

  __list_del_entry_valid_or_report
  __rmqueue_pcplist
  rmqueue_pcplist
  get_page_from_freelist
  __alloc_pages_noprof

The concurrent eject path was:

  undock_store
  handle_eject_request
  hot_remove_dock_devices
  acpi_scan_prepare_remove
  acpi_bus_trim
  acpi_scan_check_and_detach
  memory_device_handler.detach (acpi_memory_device_remove)
  __remove_memory

Testing
=======

* Reproduced allocator-list corruption before the fix with the QEMU/AML
  fixture above.
* After patch 3, memory blocks are reserved before removal callbacks.  If
  onlining wins, reservation fails and undock returns -EBUSY; otherwise,
  onlining is rejected until removal completes.
* Patch 4 uses KTAP output, runs from a separate output directory, and has a
  standalone-install path for the helper and fixture document.
* Patch 4 requires hotremove before onlining offline memory with
  online_movable, waits past dock_in_progress()'s cooldown, verifies EBUSY,
  restores the original block state, and captures diagnostics in memory.
* Fixture/setup skips exit with KSFT_SKIP so the outer kselftest runner
  reports a skip rather than a pass.
* `git diff --check` reports no errors.
* `scripts/checkpatch.pl --no-tree` reports no warnings or errors for patch 1.
* `bash -n tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh`
  passes.  The new selftest must be run only with the described QEMU fixture.

Partha Sarathi Satapathy (4):
  drivers/base: memory: Guard state changes during removal
  ACPI: memhotplug: Prepare blocks for dock removal
  ACPI: dock: Reserve memory before undocking
  selftests: memory-hotplug: Add ACPI dock undock test

 drivers/acpi/acpi_memhotplug.c                 | 140 +++++++++++++++
 drivers/acpi/dock.c                            |  49 +++++-
 drivers/acpi/internal.h                        |   2 +
 drivers/base/memory.c                          |  70 +++++++-
 include/linux/memory.h                         |   9 +
 .../testing/selftests/memory-hotplug/Makefile  |  16 +-
 .../memory-hotplug/acpi-dock-memory-hotplug.md | 107 ++++++++++++
 .../memory-hotplug/acpi-dock-memory-hotplug.sh | 203 ++++++++++++++++++++++
 8 files changed, 587 insertions(+), 9 deletions(-)
 create mode 100644 tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.md
 create mode 100755 tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh

-- 
2.43.7


