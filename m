Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14DEE606A69A
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsC749LK
Received: by kanga.kvack.org (Postfix)
	id 00E7E6B05B6; Tue, 15 Dec 2026 16:54:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F28506B05B7; Tue, 15 Dec 2026 16:54:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E17196B05B8; Tue, 15 Dec 2026 16:54:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A5B2B6B05B6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:19 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 653141C004D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:12 +0000 (UTC)
X-FDA: 85547571144.04.782821F
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by imf09.hostedemail.com (Postfix) with ESMTP id AE29A14000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:10 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QsC749LK;
	spf=pass (imf09.hostedemail.com: domain of 3AbchawgKCFY1AyH9y084CC492.0CA96BIL-AA8Jy08.CF4@flex--dmatlack.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3AbchawgKCFY1AyH9y084CC492.0CA96BIL-AA8Jy08.CF4@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371650;
	b=x+P4mYi0UYLQRzC2acWqHE3aMSIWEEe6rnlTHdZUNIIMEXY5xwK0j4BGOcSNE1JmU3TCJo
	DmW51Wj+yus/Bo/qprj86LdyGm7GT8xrGk9hdcuYZpXh3+4mY+4YxiRR3veHSXhbaRENWo
	0vutoyeZ833VCiSNea2j2HYaY6ybiU4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371650;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=EWQsI5TgQv9LclEd43dq7Wc+AvrHeLwIQVUv40lPQPg=;
	b=VaIV+hzJNazZ/LY4y0BRKdTAywrRASooPM04M7weQgmsdC3KtJe4TgbBviht1QrpZ1jI3r
	k1DBBs8HY4sgYNdxUib/L4ZgiCiWNEGb9nwDq+W6p2ckbCxCrN9oo0txF4+VVGXyM6ivDG
	j0RvOGVEL3pUG/KfR4EgW2cmGCV6EXw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QsC749LK;
	spf=pass (imf09.hostedemail.com: domain of 3AbchawgKCFY1AyH9y084CC492.0CA96BIL-AA8Jy08.CF4@flex--dmatlack.bounces.google.com designates 209.85.160.69 as permitted sender) smtp.mailfrom=3AbchawgKCFY1AyH9y084CC492.0CA96BIL-AA8Jy08.CF4@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4eddb5e483fso799636fac.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371649; x=1797976449; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWQsI5TgQv9LclEd43dq7Wc+AvrHeLwIQVUv40lPQPg=;
        b=QsC749LKimj1j6pxRjvyYbtEr0/zF8/cNwMP+mx44nkwllaSrLcp1Q7vDevmi1I+CY
         gp1v1jZg9l6GxWDKaSzMK/XO8JrBrs5/HvdUPk39ne9mb7DqNWB6QfoaFpj8SdMrZ/me
         HrGkWB/TT/aDZoF5e0iqzOuXGF69OJdmNm052ge5HdI5wEIXxODVqwogjD2qe9yYIJTb
         eTXeqVojbZvJtdszB/BQl24SVna4pUob90eEMyP8M6g7n4fck8b4jW+kfjzBkO3KctLI
         NG7Fz4v6EhXMa2YQhd93NYAkOj+Nc6Ek2H03VnV+NpzzizqLWMb4oim/Fskm8jJI6eU+
         8muA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371649; x=1797976449;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWQsI5TgQv9LclEd43dq7Wc+AvrHeLwIQVUv40lPQPg=;
        b=A8YlZ/aAbQn72O1zI+yRuMHVn0ERGgI/4unectx/u8k9QeYrheG+8NQmczA/UjFzyg
         Qe9vt3ffm/SR49IKtfm1A9ABSUSRJuLbKtMUtfpArAO4PW2IBoz6qG+dt6E9/xKUi+t8
         kJGOSZIGGT1riAxrfOzAbH1UGiftGIedjDkVcFuSYbdoblEpmO50lkqk9sypHHGeo50x
         PoSM++3n/JLSJrnjejq/KfGdMgkrWhFyzuLKg0t/+jrgQhHC30Kr44htB4qJMes1dqfH
         bcr0/gIK0YwKasDxP2QlTEnx6SWcuaB5avV2tH17eeyXEigsq6QN66wm2SfkPAF7zBNL
         XWAw==
X-Forwarded-Encrypted: i=1; AL+hErFV500wSlpiqTbYZhxg123gc16nJyWgl/8dDL1AtPxI1AwJgLWdN/jxGv7iHSSX9NpxriSUQXxKEA==@kvack.org
X-Gm-Message-State: AB4q+uGYRwhlgSHJmigfLvkBF9kqYHODiiRHkKXgYugG4ClUqHuOcYie
	MvVjdgv+/2VRgM9zZ3wYp1hL19wD+2JJaT/PachmeJrnLWyfIqanH4daBqx4Jc+UotBzBLVjkSB
	MgN+abaxo1sigdA==
X-Received: from jabe18-n2.prod.google.com ([2002:a05:6638:e152:20b0:624:94c5:dc69])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4d04:b0:70d:9063:1ff3 with SMTP id 006d021491bc7-71f4bd6279fmr555966eaf.0.1797371649305;
 Tue, 15 Dec 2026 13:54:09 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:46 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-1-dmatlack@google.com>
Subject: [PATCH v3 00/20] PCI: Index saved configuration space by offset
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: ii9kdkz64iewikokrxn8a3n7988wqypo
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: AE29A14000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1797371650-400945
X-HE-Meta: U2FsdGVkX190xl5wyyXIHgWfnL1/UD1y9wEviRhwP6Pwf5ydyRRSSu69I9El+pbphlyXLgiSpNTwFr2Hik1mV8uXVjaqodETA5is9UmO8FAu/uMgbmWbiELUVq31emmN88EH0ZY6l0Gx7/kJ6AxOjaCbsxUGXcD9FcvEbkbVjGSRQUnfgZMAp28svC9DV2ym3+pqUeFwXSzJo6z8+dl0RZJzj8mOgD6ZdFzFhqBOSJhXFEW78lOXB2i2yGF/8YkvxI3U9Ay90qhRWq5nQ8ijem0iMCdvn5TEANsh9P5N74Pf6x9llcHfPD959dximbBLoE8uj5xWjD4KIwB0toL5ZZsPhXrkChqW2ndHELZxB+JMPKRK9llL6YgBFpSutqE4OqrJzYbJavkiodCTjFyN7q+SQ7+NZ5DozPBzBNQR0Bs8LhBK7mfm3r530NL8cn/Pij8xg8PXjziBxEU4nuFBwxebMMkNqXL73CiCZd0SnJEo8H093YhfGQDLFqaQopx8X6tXsH2PKs4tNB4Fv/jkXBlIEtBDVnMShGIqHmglpTWCzXHyXw3xJiHvsEKs5vk7rQGeTeovEWPUaLrs8jqmx95xlCdrVPD84mgdjthljC2qlFLybAPW9jy65k5khv4luJjkPLreZtIkl6PVnicDZzxjLp8YLN+QCZZH9GMNPZA0i1ItZDJK0qMlzG+jPwl8DIsjQLLAltfEIXvzKdqRGcHuWCqV7h6nJCGA0qTIcQfLI8yXzSULC55sVEY9Fn3S6uezIYamlS+oXejXhVq7609gSNVBwGqDnu/rwxuobgSWqq2v3OsxCK+4Q2j2GJFpIhOV2IYWEwDGhdGi8CydGbmUuqfITS/Z/SJVY141HF84hvsHcbtOYOKi+H+s18uuRzZ1Q1zKKhNDpGuAU+5YA6TndNbuAQq+ksz+I+SrHuo6sIFhWOZcP2mt5DrngrOzhjZIFkAqWZAdfEMAIFt
 epnIgMQE
 1RM5x+7LPgVeFb+Na3kx1PgAISOMz72vYDLmMBS2TCqW7lIlFHirXzDjzuG2sbVLBtMHJHIfPGoj7ybo4gV1JzQ0PE5lyDxh/b852yIt7f3+O4OQAQDeefyIufR2cBHvlgH1cpZxjnjG3XmgnTK2bOb264z8UVngtWy+vkDVUWCtCAIyb9HE1PrKlHIbFz2+PgWt5HGs5DpWpnxeIzCVLbKkDTEQou/0TA6whYsnfxQ6DA6ECyK555o/gwMqNCUeXnraCKFQJJ7dNfLj+K5PD8Gvnj8FeKT4H8r9oRmELGpytN5aO+YDinJNPLgbEchUbMnoZuCcrmt0srKvXtXJQd4XD3kwIcqtSX+2X7z+ci+AwqJfTH6ZeqDWewHWZneUw9YKCkDpQrvJiaajCM88n6axrhCGRj23O9FsuvVcZ38HwJKHgk2/8rVf40I6TX6/mG0yus5hb3Y5OgnqzfHsGQsb+A7//W/3H42Sf3tSBbGH1TTHILzgYlJNGJHUhbWC5Eq1oEtLSNPwe9bry27vpj4ho7XMcM65EJLBydMaPth9mxjjkan4+HCYXyspXns1LIu3kZHbN6mvHdoZIfSGbZwXG9ri2tNtvLtD8xT3IfkV8EZdRe/W9XPR3LF+zjp9fYvDoZVnyaShYlubLQ7GLetdEiO7E5d4a4FJQsejwWaHMTbxYug+81MZkQwhv5qEcl4BWXRZjCxjEnyMCsmlf0/47Arhppj5jRLbOr3jh5Dnx4UMQ50joPDyeI0SXYsyNrdr2lkJww/EjVMsJDDjkFd++BusOKmCbP/nz5RZX3SlZ5jeIj++HJrmSVpOZTyLW+Hz8pB79OKwbKoI/WcLzsWhbfIDCDdm0zHe8OCAU9gOk92ordyWXcIPZG5S6H3o9kYpN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series can be found on GitHub:

  https://github.com/dmatlack/linux/tree/liveupdate/pci/savedstate/v3

This series replaces the per-capability save buffers and
pci_dev.saved_config_space with a single per-device store of saved
configuration space indexed by offset, lays out struct pci_saved_state
the same way, and adds helpers for drivers to preserve struct
pci_saved_state across a Live Update.

The main motivation here is Live Update. VFIO snapshots a device's state
with pci_store_saved_state() when the device is first opened and
restores it with pci_load_and_free_saved_state() when it is last closed.
A Live Update can happen in between, so VFIO needs to pass this state to
the next kernel.

This is not safe today because the layout of struct pci_saved_state is
defined by the kernel that produced it: which capabilities get a record,
how large each record is, and what each word in it means.  Nothing ties
a saved value back to the register it came from, so preserving it as is
would turn the private layout of every capability save buffer into Live
Update ABI [1]. Indexing saved values by configuration space offset
makes the layout a property of the hardware rather than of the kernel
version, so it can be preserved as a bitmap of saved DWORDs plus their
values, and the next kernel can decide per register what to restore.

[1] https://lore.kernel.org/linux-pci/aukvTvnfyAvahb51@google.com/

The same change also makes saving and restoring capabilities simpler
and more robust:

  - Capability save buffers were allocated at ten sites (plus one
    hand-built by a quirk) across three phases of a device's life, and
    four of them (AER, DPC, PTM, TPH) ignored allocation failure, so
    nothing in the PCI core reported which capability went unsaved. Now
    a device's saved state is allocated at one point during device
    setup, and a failure is reported.

  - Each capability's save and restore routines had to walk the same
    registers in the same order through a buffer cursor, and code
    elsewhere had to know which entry held which register. Now saving
    is a single pass over a bitmap of reserved registers, each restore
    routine names its registers by offset, and the common logic lives
    in one small helper library (drivers/pci/saved-config.c).

Outside of the new helper library (about half of which is comments),
patches 1-19 remove about 180 lines.

Series Overview
---------------

This series implements the following:

  1. Stop stex from using pci_dev.saved_config_space as a scratch
     buffer (patch 1).

  2. Add accessors for the saved configuration space header, convert
     amdgpu to them, and move the header into a new struct
     pci_saved_config (patches 2-4).

  3. Extend struct pci_saved_config to capability registers.
     Capabilities reserve registers by offset during device setup, and
     the values are allocated in one array once every capability has
     been initialized (patch 5).

  4. Lay out struct pci_saved_state as a bitmap of saved DWORDs plus
     their values (patch 6).

  5. Convert PCIe, PCI-X, LTR, L1SS, AER, PTM, TPH, DPC, ACS and VC to
     the store, one capability at a time (patches 7-17).

  6. Replace the per-capability save functions with a single pass over
     the reservation bitmap (patch 18).

  7. Remove struct pci_cap_saved_state and the code that managed it
     (patch 19).

  8. Add helpers that preserve a struct pci_saved_state in memory
     handed over with Kexec HandOver (KHO) for the next kernel, which
     callers reference by its physical address (patch 20).

Design Notes
------------

  - The configuration space header is embedded in struct pci_dev, as
    before, so that saving it cannot fail. Capability registers are
    saved only if they were reserved during device setup.

  - The reservation bitmap and the saved values are allocated during
    device setup. If either allocation fails, the device is still added
    but only its header is saved.

  - struct pci_dev grows by 16 bytes on x86_64. Each device also
    allocates the bitmap (8 or 128 bytes) and one DWORD per reserved
    register, in place of up to ten per-capability allocations.

Patches 14 and 18 change behaviour slightly: DPC Control is saved only
if platform firmware granted the OS control of DPC, and PCIe capability
registers are saved with raw DWORD reads.

Merge Plan
----------

This series applies on top of the next branch of liveupdate.git
(507b1167dcd8), which contains v11 of the PCI core support for Live
Update series [2] plus fixups from its review.

This series is targeting Linux 7.6, and is intended to go through the
PCI tree once the PCI core support for Live Update series has landed.
Patches 1 and 3 touch the stex and amdgpu drivers, and need Acks from
the SCSI and amdgpu maintainers to go through the PCI tree.

Patch 14 should be applied after commit b7e91bf93854 ("PCI/portdrv:
Bind DPC service based on host_bridge->native_dpc") in the PCI tree's
aer branch. It saves DPC Control only on ports where that commit binds
the DPC service. Without that commit, DPC would be left disabled after
a reset on ports where the OS owns AER but not DPC.

[2] https://lore.kernel.org/linux-pci/20261118223704.3286085-1-dmatlack@google.com/

Testing
-------

All patches were build-tested individually. The series was tested
using the VFIO selftests, which reset devices many times and so exercise
the PCI core's save and restore paths, in a QEMU VM using an emulated
igb device, and on bare metal using Intel DSA and NVMe devices on an
Intel Emerald Rapids server.

To check that the series does not change what gets restored, every PCI
config write made by the kernel with and without this series was traced
in QEMU (pci_cfg_write trace event) while performing FLR, PM and VF
resets, runtime suspend/resume under vfio-pci, and the VFIO selftests on
an igb device below a PCIe Root Port, and while resetting a PCIe switch
Downstream Port. The writes to all of these devices were identical. Of
the capabilities this series touches, that setup covers PCIe and AER.

The series was also build-tested on x86_64, i386, arm64 and ppc64le,
with gcc and clang at W=1, with sparse, with CONFIG_PCI_LIVEUPDATE
enabled and disabled, and with each of CONFIG_PCIEAER, CONFIG_PCIE_DPC,
CONFIG_PCIE_PTM, CONFIG_PCIEASPM and CONFIG_PCI_IOV disabled.

The helpers in patch 20 were tested with the PCI Live Update selftests
[3], extended so that the test driver preserves each device's struct
pci_saved_state along with the device. On x86_64, arm64 and riscv64 in
QEMU, for every tested topology, the next kernel retrieved the preserved
state, dropped a saved DWORD it does not reserve, and wrote back on
restore a register that had been changed before the Live Update. The
test driver also preserves a second copy of the state, which the next
kernel discards with pci_liveupdate_discard_saved_state(). The full set
of patches used for testing can be found on GitHub:

  https://github.com/dmatlack/linux/tree/liveupdate/pci/savedstate/v3-test

[3] https://lore.kernel.org/all/20261202003955.3607156-1-dmatlack@google.com/

Future Work
-----------

The next version of the VFIO PCI Live Update series will use the new
helpers to preserve the state that VFIO captures with
pci_store_saved_state(), in place of [PATCH v6 05/27] [4]. Please see
the PCI core Live Update Roadmap for the rest of the planned work:

  https://lore.kernel.org/linux-pci/20261001232133.560284-1-dmatlack@google.com/

[4] https://lore.kernel.org/linux-pci/20261102153656.1431701-6-vipinsh@google.com/

Separately, a failure to allocate the saved state could be made fatal
to device setup, so that no code has to handle the saved state not
being available, and pci_saved_config_available() could be removed.
pci_device_add() returns void today, so a device whose saved state
could not be allocated is still added.

AI Assistance
-------------

This series was developed with the help of an LLM-based coding
assistant, which was used to draft code and commit messages and to
review the series. I reviewed every change and take full responsibility
for all of it.

Changelog
---------

v3:
 - Rebase onto the next branch of liveupdate.git, which contains the
   PCI core support for Live Update series, and target the PCI tree
   (Pasha).
 - Drop the patch that allocated the DPC save buffer during device
   setup, and reserve DPC Control only if platform firmware granted the
   OS control of DPC (Lukas).
 - Move the configuration space header into the store, with new patches
   to convert stex and amdgpu away from pci_dev.saved_config_space
   (Lukas).
 - Allocate the reservation bitmap sized by the device's configuration
   space instead of embedding a 4096-byte-sized bitmap in struct
   pci_dev (Lukas).
 - Rename struct pci_saved_caps to struct pci_saved_config, give its
   functions a pci_saved_config_ prefix, and rename the read/write
   accessors to get/set (Lukas).
 - Make the get accessors return the saved value, and add
   pci_saved_config_available() for callers that read saved values
   back (Lukas).
 - Drop the per-capability "unable to reserve" error messages, and warn
   once from the store instead when a device describes a register past
   the end of its configuration space (Lukas).
 - Keep the local aer variable in the AER save and restore functions
   (Lukas).
 - Take the ACS Egress Control Vector size from the saved ACS
   Capability register.
 - Fix inaccurate claims about allocation failures being silent, and
   explain earlier why the quirk-built save buffers can go (Lukas).
 - Reserve the L1SS registers once the reservation bitmap exists, and
   WARN on reservations made before then (Sashiko).
 - Don't save a Downstream Port's L1SS registers from the port's own
   pci_save_state(), since the device below it saves them (Sashiko).
 - Reserve, save and restore only the PCIe capability registers that
   the device implements (Sashiko).
 - Reserve the ACS registers all or nothing, fall back to enabling ACS
   from scratch if they could not be reserved, and bound the saved
   Egress Control Vector by what was reserved (Sashiko).
 - Access saved values with READ_ONCE() and WRITE_ONCE(), and update a
   saved 16-bit register with a single store (Sashiko).
 - Add pci_liveupdate_discard_saved_state() to free preserved state that
   will not be retrieved (Sashiko).

v2: https://lore.kernel.org/linux-pci/20261106004218.604799-1-dmatlack@google.com/
v1: https://lore.kernel.org/linux-pci/20260924173501.856380-1-dmatlack@google.com/


David Matlack (20):
  scsi: stex: Don't use pci_dev.saved_config_space as a scratch buffer
  PCI: Add accessors for the saved configuration space header
  drm/amd/pm: Use pci_saved_config_get_dword() to restore config space
  PCI: Move the saved config space header into struct pci_saved_config
  PCI: Add an offset-indexed saved config store for capability registers
  PCI: Lay out struct pci_saved_state by configuration space offset
  PCI: Save PCIe state in the saved config store
  PCI: Save PCI-X state in the saved config store
  PCI/ASPM: Save LTR state in the saved config store
  PCI/ASPM: Save L1SS state in the saved config store
  PCI/AER: Save AER state in the saved config store
  PCI/PTM: Save PTM state in the saved config store
  PCI/TPH: Save TPH state in the saved config store
  PCI/DPC: Save DPC state in the saved config store
  PCI: Save ACS state in the saved config store
  PCI/VC: Split the VC Resource Control restore into a helper
  PCI/VC: Save VC state in the saved config store
  PCI: Save reserved capability registers in a single pass
  PCI: Remove the per-capability save buffers
  PCI: liveupdate: Add helpers to preserve struct pci_saved_state

 Documentation/PCI/liveupdate.rst              |   3 +
 .../drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c  |   8 +-
 drivers/pci/Makefile                          |   3 +-
 drivers/pci/access.c                          |   2 +-
 drivers/pci/liveupdate.c                      | 147 +++++-
 drivers/pci/pci.c                             | 432 +++++++----------
 drivers/pci/pci.h                             |  63 +--
 drivers/pci/pcie/aer.c                        |  69 ++-
 drivers/pci/pcie/aspm.c                       | 109 ++---
 drivers/pci/pcie/dpc.c                        |  45 +-
 drivers/pci/pcie/ptm.c                        |  37 +-
 drivers/pci/probe.c                           |  12 +-
 drivers/pci/quirks.c                          |  30 +-
 drivers/pci/saved-config.c                    | 453 ++++++++++++++++++
 drivers/pci/setup-res.c                       |   4 +-
 drivers/pci/tph.c                             |  65 +--
 drivers/pci/vc.c                              | 282 ++++++-----
 drivers/scsi/stex.c                           |  11 +-
 include/linux/kho/abi/pci.h                   |  32 ++
 include/linux/pci.h                           |  39 +-
 include/linux/pci_liveupdate.h                |  28 ++
 21 files changed, 1169 insertions(+), 705 deletions(-)
 create mode 100644 drivers/pci/saved-config.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0.rc1.299.g237ac43ce3-goog


