Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEAED606A688
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NsvRbY9s
Received: by kanga.kvack.org (Postfix)
	id F1C546B05ED; Fri, 11 Dec 2026 14:38:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF46C6B05EF; Fri, 11 Dec 2026 14:38:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0A2E6B05F0; Fri, 11 Dec 2026 14:38:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BC0B56B05ED
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:38:44 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1A938A0BB5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:38:44 +0000 (UTC)
X-FDA: 85532714568.03.3FAEA4C
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2F71F140009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:38:41 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NsvRbY9s;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3QFEcawUKCLMimhlbZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3QFEcawUKCLMimhlbZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797017922;
	b=K7FxlstcxbdUy37SH0qwJz0f2T47aF1kcz6miwqmD34rznXgt6bYWqS62j7jL10pkoYdCe
	G8vqp87wt1njypx7pEfTyrM/VVA+ybZksar0USan0mMWduoRjuBrHf/pT1IK60emVCJybU
	HNme8ait1+bqaFHHxVIgSIO1/3SLXG8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=OyWPBm3XJ5FCP7tK3JmwnYuAq9Y6ivV4471sBf49xrY=;
	b=hFGpifw9kWYXh5bYEVCM5OXddFgjvbPwECYB4eI+JkaNVtw2sfX67k7FFB18QGJ5h4epWK
	p6Su1I4X/Xnaz8GkLbaHene/dK/TdgWDzj2YOFdYd/G0R/FILiN2yQuo7bxRZ8OyZxOIvH
	AWjEgu1I3qNKvAkwI8uz4ZLERYU2mPg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NsvRbY9s;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3QFEcawUKCLMimhlbZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3QFEcawUKCLMimhlbZhhZeX.Vhfebgnq-ffdoTVd.hkZ@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c554524041eso115356266b.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017921; x=1797622721; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OyWPBm3XJ5FCP7tK3JmwnYuAq9Y6ivV4471sBf49xrY=;
        b=NsvRbY9sM2tOLMsZygKM9ZUBFiOZGyeedCmy1oQzjHKRYO2YZ4OmGl4JR5bpbAfois
         jh2FP0rJGUrlDY+YKeNk65SXdWUA6KBL2vXc7QV0LmiVEsUunHFVpI5IHsqQ7Lxl1W1l
         8G8OLgUbm3s4sB7DJrIdQEHamTmjhgPgkq9nfDxDitbPDRv7rkQbfD+zKMgHr57eVOTG
         T2NWfqZjLIaHSzWpERL25X9uLaspBj7ayr90I8WWDI4jh4oE+nXafRJNoD6ueyJcHORc
         7s0heEOJQGZBW9/XUnav6r2aptUWXEP0B3fzU4XV2QbDT5aG/Ov8+cH6GHKZ4u5BWlYh
         agsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017921; x=1797622721;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OyWPBm3XJ5FCP7tK3JmwnYuAq9Y6ivV4471sBf49xrY=;
        b=RO8cM012UQD8fnezWz+Y/RHVe9GtF1B3n8Fl6fhxwyfmlTZPi2UXcV8diEnO2/0GVy
         nb1zUx55hqVc6M3JCVNM1bxHm3Q+1rYpvvJUfRFVwWh/Hy0X4r02tBJRWgl1jyzMsKfE
         nc44H5Xd7Wx8O8y2nVZamoIx03k6xlcY6t68yu+rtcleZ2toIz0Aik8UxoMVBVP4zhZb
         ga3v80Y90k2pKmQfHuk5s7Kpzf4GdC1LGB5erUSKRFDiVDhVAFYaN3r/zzb2/l8cc3Lt
         APo1K0O6mXecbpMLOoB8ZR2LrYKnABiX+fERurBtUkXku+bvwxFYa0ouRlwYt0eE3D+T
         Gfpw==
X-Forwarded-Encrypted: i=1; AL+hErFMwm2qzt59+IpOuoE0N4/bb0aODR5zY08+aesR+7irsMwU8EZWl/yWr2NWCSJPsc0GNFWBQ+5DgQ==@kvack.org
X-Gm-Message-State: APuU4Z/AYjtV83Wy0mXi582BcuCuzyTcicWVOAEy6UaOnxRwaUcmB/Kj
	9rJ5EweC9VImGdTKzNLYtAmnBqDUBxKhQgy34zTgz0OLmIxTfXJqi8u+q3c+6xw+dT5RT8vP91t
	S5A==
X-Received: from ejhf15.prod.google.com ([2002:a17:906:2c4f:b0:c54:df32:4cee])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:940f:b0:c52:5860:b90a
 with SMTP id a640c23a62f3a-c55d153be36mr277195466b.49.1797017920445; Fri, 11
 Dec 2026 11:38:40 -0800 (PST)
Date: Fri, 11 Dec 2026 20:38:27 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADNRHGsC/y2MSw6CQBAFr0J6bSfDYPBzFeOC0G+0FwzYA4aEc
 Hc76rLeS9VGBaYodK02Mry16Jgd6kNF/bPLD7CKM8UQ2zqGMw8DC2SZ/Mg685g5GcDNUVKHVk5 NuJDLkyHp+g3f7j82vBbvz/9x3z91WWmlfQAAAA==
X-Change-Id: 20261208-mm-dedupe-init-on-free-34dfae6d7309
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
Subject: [PATCH 0/2] mm: Skip zeroing user folios under init_on_free=1
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Alexander Potapenko <glider@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Barry Song <baohua@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Hugh Dickins <hughd@google.com>, Kees Cook <kees@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Samridh <samridh@modal.com>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: mhtn9eprrm6ancabphwsne7gbiitgn9w
X-Rspamd-Queue-Id: 2F71F140009
X-HE-Tag: 1797017921-244676
X-HE-Meta: U2FsdGVkX1/sNZj4UxUbDS/F9NprRqzyzDOaR53WPLles+S5kmeiAuWYubtXgG2HvqfLGS2sf2oMh/Xdy+Fbo2O3+mA3Ej1JG6G3BwUTAfalFkt7V+XfCmEsXBSTxCljE+/BcNNYynlgqr08wWY5Yx7Gk4lk+QQU+j5085xuayPpObWJM3CwV0rbLqtyOndv5fVBxVqyPicSdCJTS48LAMmvNbuLAZAG181CCOuqcCYeaZwKCXnHm1sr/3KbuZPPFXWs3GGL0j9xE0ZWvgQ78rF/CGV5OE+EKokbfoMVVNL3eARTyBbPQH0ANMrKs22TG270Asg1eL+eWiQ55+xNl+wV5orBLubY+CpHL0wejv4Cxb2MvX/yygXiyW5bybBfo6zfjFXpw0ccedVaTNFIoEqD9zzlt36mlCctUmXv5XsXv+USMfLlxIQJc7G9K+EiWQ7xjsykniHsuxbEY1S4ZUcLxeZST7vAZiyDFLGFXahnD50kRvcPbcswgeQ3mZW4d6M2yum1rMRK7Y5/OiXqXnQHJdEzwPrCqDnAyKLIztAK/QExUZcgiz4FboycOY/S4W5AQjNULJsWClTDU9DT/dUlgGA4b6cVQZODG72+2fOfmQeMeHwZW4Mu1U1bT19voxHeZhKW2ay7hhNvd+1yoBUyhkm4KN1mopNBifVdc7wI/IMWHFa3pLRav5UGZZSHQCuXmNUNzqO46AEaHJ5R6MWebIJfpmdPDmnzZoue/NjxxQ22JIM0Q/1HkrNDZQ/fVRo9kG59uWQ+vDre5lrDCDV8kJinWh17WX4i69iO+iem3D8vUn3qp4PrgpovQOkRcmUG7k+GbKxmJ//xhFbT7P/8kAI1mVuBsVUcjxOObY4tGOEUnLYWuQRy+ixUEaIOZ4iVGcx33GlsEYmWy8tnENh1G3vvwOIH3STznyXnMMj9xf1BBxU2PUy0mwn0xro/7RHOICScMY+1Aj37QbT
 E6lyXWRc
 zh4JLO4z2SkluJCjVZ5VXnR5oCvFSXTDXu8qlATa4chriSy41N+CfyDtRXpSQ5WkmY+83Z+dC/N4TNzZELQprXnbRPz5naP3nmcq4pzg0Lccm+YnBznTKewa3hBWB6WIUr/xXGDtmpr3OZpoO1NR7HEB8nXHgtLYAZsgxu+HaYO5l1RL3ThMPU8j7bhOMNOLXXRwWeAaKaE23RQqPkwvjA026JxLJNxAlN71w6o6VQeGnaDPmP7fgt6BbRqK6NZZNUGLghAv44Xo9ROluTPwV6ztkDh6zyDb2luByo4ktZZljkQDBJu+uRDPJElWbhF2/fWcRd26MvLDosf8RrqvLoEBAAXSPrE1X4DeaTWQQWUZGkDfHDMT9irUTbscfvztWtUQ5ztlEjB4EVSAvRpn3QqNJGUFGOpdkpMq3fXqNvq6ccwWJ0QgQlSWPVYgGVKrIpzO4iTdwpexTVfPmBoqeZ6lWMRmtx8YMKK4gxJyUtIrRII27d5dgCmn9e2AFWayAEJjj1d7sXAdvynp+cKIqyRP2SRWi59GvsH4JDE7D2sw7OqMpXMlz0xbcEJ/k7q/vCB8m4OVLB0xFGZggSyuc4kEcZmcUbWBaKtwr6Vkf+w7guabn/Clqo5izsUrs8eDf8NjXR2ofcbO0nTcbGmROoC4mzoDPV3VXhkgZyM3tg0s35vUCbGkegc+NgrzD5zXDHTk/of9jr3g65fnUyRE/XUR1UfKM5/eKVW/MsUPFUQPCjjWXMT8XGYS6fAR6vHqLuATZiSN4XWG1YGkW4R358oG6jMvBhrePHgqbjuStI4fXRdxWtNbq5oKDE+qIiRwxVeGRXbN+/R+oZkZiuMcbpFNwSfHlVODO6N+MTGJfTroZomBj4MjlUOmksDai9dkEzPD6hq9f964tpjkpL9zUv2a1U7IZdHc+EB0V/ef4sZFTNQSvob6jiZ3YfwKRF59VzcKwKXjFRCfg5kNdRBT4f8hFKg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on mm-core/for-next @ commit 5c05274b2f45)

This series removes the unnecessary zeroing of multi-page allocations
(and on some architectures order-0 ones) under init_on_free=3D1.

As a motivation, running on Google Pixels with Tensor G3 through G6,
booted with init_on_alloc=3D0 init_on_free=3D1, and following

- for 64KB (THPFS=3D/sys/kernel/mm/transparent_hugepage):

      echo never  > $THPFS/enabled
      for f in $THPFS/hugepages-*kB/enabled; do
          echo never > "$f"
      done
      echo always > $THPFS/hugepages-64kB/enabled

- for 2MB:

      for f in $THPFS/hugepages-*kB/enabled; do
          echo never > "$f"
      done
      echo inherit > $THPFS/hugepages-2048kB/enabled
      echo always  > $THPFS/enabled
      echo always  > $THPFS/defrag

I measure the pinned runs of

    # 'populate-only' introduced by [1]
    perf bench -f simple mem mmap -f populate-only -s $SZ -l $LOOPS

with SZ=3D2MB, LOOPS=3D200 warm and SZ=3D128MB, LOOPS=3D1 cold, measuring m=
ostly
the duration of mmap(MAP_POPULATE), giving the following speedups to
mTHP and PMD THP on arm64 under init_on_free=3D1:

                           64 KiB                     2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510      1.31-1.34x   1.33-1.35x    2.35-2.38x   2.89-2.93x
  [G4:3]A520      1.23-1.27x   1.27-1.28x    2.60-2.76x   2.85-2.90x
  [G5:1]A520      1.28-1.31x   1.26-1.28x    2.27-2.51x   2.55-2.62x
  [G3:7]A715      1.38-1.40x   1.76-1.78x    2.82-2.88x   5.94-6.02x
  [G4:6]A720      1.41-1.43x   1.63-1.65x    2.86-2.94x   5.12-5.19x
  [G5:4]A725      1.45-1.46x   1.74-1.80x    2.32-2.40x   4.69-4.95x
  [G5:6]A725      1.45-1.46x   1.72-1.76x    2.60-2.65x   5.68-5.81x
  [G6:1]C1-Pro    1.44-1.45x   1.61-1.64x    2.97-3.01x   5.44-5.49x
  [G6:5]C1-Pro    1.44-1.45x   1.63-1.67x    2.73-2.77x   5.40-5.46x
  [G3:8]X3        1.64-1.66x   2.34-2.38x    3.30-3.44x   8.09-8.36x
  [G4:7]X4        1.22-1.28x   2.28-2.30x    3.67-3.92x   7.54-7.74x
  [G5:7]X4        1.44-1.47x   2.80-2.82x    2.94-3.28x   7.49-7.62x
  [G6:6]C1-Ultra  1.40-1.41x   1.90-1.91x    3.26-3.34x   8.18-8.29x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

This was captured using a backport of this series to 6.12 (i.e. guarding
folio_zero_user() with !want_init_on_free()) since it's the only kernel
all DUTs currently support, unfortunately.

[1]: https://lore.kernel.org/all/20261201-perf-populate-only-v1-1-5053b83e6=
45c@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (2):
      mm: Fix user_alloc_needs_zeroing() comment & flow
      mm: Skip zeroing user folios under init_on_free=3D1

 include/linux/mm.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)
---
base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
change-id: 20261208-mm-dedupe-init-on-free-34dfae6d7309

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


