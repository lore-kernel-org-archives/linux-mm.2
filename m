Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A31B5606AEA4
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=d8Iqb4dE
Received: by kanga.kvack.org (Postfix)
	id 7B81C6B00EF; Tue, 29 Dec 2026 11:20:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 768886B05B2; Tue, 29 Dec 2026 11:20:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6567E6B05B3; Tue, 29 Dec 2026 11:20:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3C45B6B00EF
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:20:29 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A779C1A0721
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:28 +0000 (UTC)
X-FDA: 85597533336.26.A3F9D21
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf12.hostedemail.com (Postfix) with ESMTP id A9A8440006
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=d8Iqb4dE;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561226;
	b=rrpcetc5racRsK0l3aNRXQ6e+y0uUr5DfgM+Ib12A9Lq1Ab+oNYY9GP4FPw7W5f5cf7C0f
	pQck+OTC01ThwhjjIWWagbsWwIsprxX+9awFpteqLLt93MsSm41cvKEKmVNuCfcFSs0j26
	TJvPqYt925p6w1JxsVFvf4CMcHJ0GFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561226;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
	b=hHpfdhobrYdf8cN+b6/JD16yBBLaiChBYWfZN7va2/c0AUIxPO7JfxPARqQDShF1NHV63E
	BGXxpakvHQpxb+x15BGYPi3idrIsEsb+Hm15TDgHPaZ9XrjnMtDirVzL5qjsqeGjWahWg/
	1WMCGEqrs2LyfViZD2WRHniQkQFmW7M=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=d8Iqb4dE;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so58293025e9.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561225; x=1799166025; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=d8Iqb4dEiEaRiUBcr+wkzvgnc6EkWjVFkHEMlvruH1WcqG/Mrb4upgaXyjzcTrd1EI
         Z5+e6u0B8NOwKwvNIKRti64k+n/fBV9JMWXSVLeavkBmqxoAAzCNYmp7DBWvd/d9gFtq
         kRV2eGgeZ7czBelFjbj53l3zbXw+mTOqlrhkY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561225; x=1799166025;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b+PDrksIOJX7Nsb8A664y0W2xdZE2eZTHyAV3Fe0FHc=;
        b=hUPDySWvsXA1wv6JnwChiSn9pU3CMGnVM1zQaqDFaev6g0bcJxB4Hx7AgsVifBxkOn
         h/oijjeOavlK4UyRa82VBrnfQcCTsVDxyWeyrFBfhoQWq+WeN15hjpLvPXAZM6v4mD5z
         p7MIxdcMZa6s4Xixrikl/x3OrWA31+6nIlF+1WxP+EYG6UuGLkDDrtOIpSwuNzhhIC6M
         1opMjH9JNes5lKyRTr7HYax/gGXADmnKvmpL+9rtbD1/UuAJNlGMgO0XMKsybqKMkKCO
         2yzfbIH5/soXyRv5yj14lHhaNdPD6INM9x1C6YmHTKbIfP7lUen43KNFyV3h5zcxwwuh
         nHSQ==
X-Forwarded-Encrypted: i=1; AL+hErFv5qWVPa6mAh1azdYKOi1O535X46eWlWKhGBpHwevLWNkWaw4lXSAeBh2Q+HMWUT2eUEsxeCkw8w==@kvack.org
X-Gm-Message-State: AB4q+uFsfIqIcS6QyQQU+ZpCx73DRiYIPBvinbsg3BNNL6a3v6t5zsl+
	V7W/geTaJhqlZwUuKW6P/ypjHoGe6n6PeeS16YCohimdOPuZ2XGePHRSZzkaQrjINzI=
X-Gm-Gg: AZFdTZc6fGh+ME7EpN+jKq5oq7qIttbOSz1dAOfZIVD/WGY+I9JQdr8AbF9vCFdv+pl
	/tz4GscNI7YKQJnnXwHQP99G0FGq/Feg/RHpcMjq0wbi3JJQMsZLPpZq4+RNwK7TmG+OsrOFY85
	CI5W3J2eElxl8O2zD2Sd5vPj5hOGJvlyp6FKAbV2JF3jOmNSK4U+oWmqofxvyeXrRDd9b0Ines5
	MdFG+RqfhKRVXQ0hVA7P92acHbngClPKsfDXD0KElUoYr+b/AmOfvKVf3Fu6Fyai2L7iKZYJAQJ
	VR1XJVDhhcG9yR3sRijAJQFLKouwSUSmkJM9pssvg7yPEuNZNQ3uxzBGyAdXTqNvY8yUyrI7kgG
	yh1bv2MpaGn2AT260dZDb5YsUVrZXd0aJRM1JTzo6POyCnWy1fzaEgjStb+Uaq0xwNIS8nhD/xd
	kVnc9Cu9Gh30O1vUEF1f4TXsqMMlCPCLUNycaxF62hc9VKNe612d2X5Cd+1qZX8/wjzICcDNWY+
	3W/eTIOeWZUeZChxqMoejsfqRmpvz8ASsuYQvu5LJ2ddDd297w4UhPm5S9pjKCfy6OmTjkOnPwN
	bfgU1oyU1zVZ9SlBDnEGWcRZ/WJFSmuxJkspkJe1P9fF+AwnIcS3hBJTpwydxtlXovqtjWkqiap
	koudvKUQdsXVaq3KKzEOuK3U/V8gKCMxoxXzNof+xXNV/sIbASl3kNkbe6h6IiVrC2oDQ+piT9w
	2n7vY54SCmRrlYgYkGQQeUktQlNLFm3p3lJaX206pM+7kg5Om2OPrr5gMpNly3hhoqhcCv5XMdL
	5RS0V5iu8n1+v92pCl6S87SOfzEtGnhUCQ=
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id 5b1f17b1804b1-4bdcf8aae8cmr289135845e9.16.1798561224785;
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm797094925e9.12.2026.12.29.08.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:24 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 0/8] kho, liveupdate: KHO/LUO observability
Message-ID: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: sb89th3ft5k1tsmjdxj9ts3fdne8y9pb
X-Rspam-User:
X-Rspamd-Queue-Id: A9A8440006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798561226-415381
X-HE-Meta: U2FsdGVkX19xZ0W32fc7UvJRpgMCH6Xak9Vlr0Tz3x+4jllu64hIG/IzDZ78MlaUMgBPSvmMwRDQ/Whp//rm2G/A4toZBOtkKt3ScA40wuyF1tz0vEKu8olViidFOWYmpg+WR+YQ7SrN4l8bCK4u9UJkc844iabntJ3UBsASSP+0Jmjlo0Qqtwj8mapUmaMocKIPEQMyyjd9rtXZHqBQiT3BZkNUVMKibZ+gQKsHJW+DowKQjCuJcaR8LsP6IZjWoiFZ50Yp6eoxtl9bbeRQl2Zcv1QSkcRCEKBGa10fY82WfIGKHFTtcmaZEisCrzPf0OiVRDNAB5D1MAgSqIzIsNrwJ7pOa6W4bippmOUIOdAgFa4HtySGSGHn58dm03VbZbfcuKsBYNak+5UD3W2M0NkuKBugZs5s+tFytLasLPkM5WyOsWNKcWo9hne4cuz+smJ7nnNEjTqxgpyXPm0meF56M57wLIPj9pludvBiLpn58V/TuX8FYGPetCt/w1Y7GthHqb4jorqRN3pXdp2MSuuVlwezMfW1A1srpcnqy3xYJFKTjK5tAFBU7MA/jNFLQJNCw7CZRyKdivE/r8YZDj9clWEarQcrkwX4vYkMJ0kcGN4iu+mDCcT/q8060+nrqD1A1DW6VdL0cZNVCvMpp4mWpqiZwCVTCf3dgXXo8YGsaYxh6DbKMmaPkRV/TB8/jfZbTZFlcDBxURL2DjTmP7lgwzMmhfYQNiKGuog8ss/bxXAqRh6esgHhaoiHvpp5Qo8Tp+AGOvYUVsGafH5+LUDZEyWEkX8EwK1zb37tUUXJDYevfkd8fNzt7Idw3R0FhZkA1ieRPDazIXuriZjJPC2KG4zIDLSLtqqSbcSCCa7yVFwETt9YNkvzVq86FBWSQpPJtQBh7SXJxv6vglUvY7AhzadUjH1JFzpjc8B4YtW+rtvWAsCxGd7YK1xVQI+iPPC0v27wtGkDiIy053x
 S8g4a+LK
 LADNc7d/GYhXjJB67NZu/UR4bxSjoj46FX3q3iGxT+00zYhBUJnkOHYsRBtBBNxvjoCPILfQC3K6DcdMDRmYsn9SciLLcOPBmggQo6AJe9vY5y8aEuzdc1vj7f93SPvNFLEkwzDxcc3T2WN43JyF+vuBBvk4GEY1XeR4c+vNlurbhyXbqGDXSSDLBdHcLR1nRkSnwc2BYC8nZj4fq0+P1L1TOtvZE7cLPE8B9FuhMjyVsQh3O1YLBeJ2mH/JNVqzQ5OgsJ3IhHkZEUio0Fc7mKmcQiPmRvcJsjvWKfLFph9kCzwQ3whlu4DUadqGzuvh0uav7c7gWymGZ0/PoXsgFHweuJDNbWCokDsON03WxMu7fa8vHjyZYLCAdw08G6eezpyjJiC04u5YQwbEpDTrkBp5rDHUgXZL4MePUcH0PwQeUxIDrCp9rdKD9MS18crUaDnsa0VV0h2+geDevxiBGz4N51D0dcyUcGQTAcxZ+9KtVcOvT9ACv2v45SlQnF6lKn7vNHrUTWxlGRy+YFTcwNoA7jtFp14BJbOSyVC9i5C0bW5CrlJkPejCPQhUNPzoyvQP2BNHH3iSjX1ZM8pju+uogjCKUW1pGVmzN02yVfn23SUS3E6tjpzhfduQZlgLzqvP0GiDEUyXJbIn9zMxRzWuAPma8WkHU+U7nzM3m1kaNSQtinUBQ4mfCQiF8CPO1Mx6vIzj+vNpvvH4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At Meta, we are moving towards using live update on hypervisors whose
VMs can't be migrated away first. We also want to preserve service fd
stores across systemctl kexec.

Our kernel rollout is driven by health checks from each host. For
example, an increase in rejected handovers or retrieval failures may be
a reason to stop a rollout, and the sequence number helps us understand
what is happening on which hosts. The series exposes:

- whether the new kernel accepted the incoming handover
- how much of the preserved memory has been restored
- whether LUO could give back the state that userspace handed over

We expose these in sysfs so the collector can read them without opening
/dev/liveupdate, which starts deserialisation, or depending on debugfs
or the kernel log.

I also noticed that the incoming kexec metadata page stays reserved
after boot, so free it once its contents have been copied.

v4:

- Count the sessions and files once at boot from the metadata handed over,
  so the counts are there before the first open (Pasha)
- Report a handover as failed when early_init_dt_check_kho() or add_kho()
  gives up on it before kho_populate() (Pasha)
- Set up the files from luo_late_startup() and kho_init() instead of
  separate initcalls, and only build them with CONFIG_SYSFS (Pasha)
- Rename struct luo_incoming_stats to struct luo_incoming (Mike)
- Count memory as preserved as soon as it is reserved (Pasha)
- Turn the states in the ABI files into lists to fix the htmldocs errors
  (Pasha, kernel test robot)
- Clarify in the ABI files what "revived" means and what the counters and
  sizes include (Pasha)
- Skip the selftest when LUO or sysfs is unavailable, and also check the
  counts before the first open, a repeated retrieve and an unknown token
  (Pasha)

v3:

- Move the LUO files from the misc device to
  /sys/kernel/liveupdate/incoming/, set up in luo_sysfs.c (Pasha, Mike)
- Split the LUO sysfs patch into the sysfs plumbing with incoming/state and
  the session and file counters (Mike)
- Give sessions and files a directory each inside incoming/ (Mike)
- Mention sysfs in the subjects, use the imperative and take the
  liveupdate.rst wording (Mike)
- Start the KHO state as "none", set it to "failed" in kho_populate() and
  only to "revived" in kho_memory_init() (Mike)
- Keep preserved_size when the preserved memory walk fails, and drop the
  casts in the size helpers (Mike)
- Say in the ABI that memory used in place, such as a reserve_mem region,
  never counts as restored
- Use liveupdate@lists.linux.dev as the contact in the ABI files (Pasha)

v2:

- Rebase onto the current liveupdate next
- Free the metadata page without reordering kho_init(), now that
  kho/in/sub_fdts is gone (Pasha)
- Drop the Fixes tag from the metadata page patch (Pasha)
- Drop the bootmem size patch and its selftest (Pratyush)
- Move the KHO files to /sys/kernel/kho/incoming/, set up by KHO in
  kho_sysfs.c, so kexec_core.c is no longer touched (Mike)

v3: https://lore.kernel.org/r/cover.1797802756.git.chris@chrisdown.name
v2: https://lore.kernel.org/r/cover.1795857773.git.chris@chrisdown.name
v1: https://lore.kernel.org/r/cover.1794383544.git.chris@chrisdown.name

Chris Down (8):
  kho: reclaim the metadata page left reserved after kexec
  liveupdate: expose incoming session state in sysfs
  liveupdate: add sysfs counters for incoming sessions and files
  selftests/liveupdate: catch incorrect file accounting across kexec
  kho: expose handover status in sysfs
  kho: report how much handover memory is preserved and restored
  liveupdate: expose the sequence number for consecutive live updates
  selftests/liveupdate: check handover revival, sequence and memory
    stats

 Documentation/ABI/testing/sysfs-kernel-kho    |  31 ++
 .../ABI/testing/sysfs-kernel-liveupdate       |  57 ++++
 Documentation/admin-guide/mm/kho.rst          |  11 +
 Documentation/userspace-api/liveupdate.rst    |   9 +
 MAINTAINERS                                   |   2 +
 arch/x86/kernel/setup.c                       |   1 +
 drivers/of/fdt.c                              |   4 +-
 include/linux/kexec_handover.h                |   3 +
 kernel/liveupdate/Makefile                    |   3 +
 kernel/liveupdate/kho_core.c                  |  44 +++
 kernel/liveupdate/kho_internal.h              |  16 +
 kernel/liveupdate/kho_sysfs.c                 |  65 ++++
 kernel/liveupdate/luo_core.c                  |  16 +-
 kernel/liveupdate/luo_file.c                  |  17 +-
 kernel/liveupdate/luo_internal.h              |  49 +++
 kernel/liveupdate/luo_session.c               |  11 +
 kernel/liveupdate/luo_sysfs.c                 | 131 ++++++++
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 306 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 22 files changed, 780 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-liveupdate
 create mode 100644 kernel/liveupdate/kho_sysfs.c
 create mode 100644 kernel/liveupdate/luo_sysfs.c
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0


