Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83D4B606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 20:24:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EDau8+QC
Received: by kanga.kvack.org (Postfix)
	id 8A6356B05B2; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 857B66B05B3; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71EAC6B05BA; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3649F6B05B2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:24:14 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BA563A8945
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:24:12 +0000 (UTC)
X-FDA: 85532829144.11.69E61BA
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf03.hostedemail.com (Postfix) with ESMTP id E7EF220003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:24:10 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EDau8+QC;
	spf=pass (imf03.hostedemail.com: domain of 36VscawUKCHIfjeiYWeeWbU.SecbYdkn-ccalQSa.ehW@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=36VscawUKCHIfjeiYWeeWbU.SecbYdkn-ccalQSa.ehW@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797020651;
	b=JlAsRkQv4MV7YFLo7R5X8VRbM5r2GPwx8FRxzwHfarENME5N0hOkMsTLHxTvss1OWFov2C
	sO2977XYN8HKIN1VcU1kZetLQlhwR8TsaL0abZeYF+d6+dy4ver1LjteeU0znzyzCAsZmt
	GZlVKscLCHPDQRtlVdnu3a/ridqBDWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797020651;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=UOKsw4sG9utMI4PeR1WmHVzSYzr3bzC87ZWifQJ671o=;
	b=bDPdfXpGLNHEofq9Myfjhz7HhMTJql5yGIfVgnqnaaSGRSwknAvW9w+hM1W6q4fGY0OGxU
	+g2NmoiaT5yTP7I4XgHVYUkBVhm7ujUFx9otkd6f4GvB/Crsz9LkSnrX8gc7i4lR336NZN
	1ltKrkH1ij1uOZR//62xlknfmFjkiqo=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=EDau8+QC;
	spf=pass (imf03.hostedemail.com: domain of 36VscawUKCHIfjeiYWeeWbU.SecbYdkn-ccalQSa.ehW@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=36VscawUKCHIfjeiYWeeWbU.SecbYdkn-ccalQSa.ehW@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5276e8e301so75571266b.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797020649; x=1797625449; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UOKsw4sG9utMI4PeR1WmHVzSYzr3bzC87ZWifQJ671o=;
        b=EDau8+QChWxC5/oTaqwwVzk+c8Jvw9pgh1JLwjs5VPLcOuJEQl6MaF8UYhL6pvkx9T
         kop+mIF7cY6mhdPnfdG81SG+xhc6e21iZkGhWj1wc4rQliWDFgJdLfsLKBcVfkD2iNDo
         7MBXbX138ilm39svmGeVjfe4TooddTVkE5/mi9TD/kNeBoWk4xxNKDPmc7nYQ/x5GDl4
         hApvj3gT7hacfuZIMO57W/DEsTgHqgEGriy/PHw6/fjHm7WZz4MUKjHnsehZyaGi6ba7
         MDVh+1ahB88TpPtBYY3qfnj58xmBRmrtMsF15fzV2kObgruinYkEDlfmDMkfilV6OnLR
         1iEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020649; x=1797625449;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOKsw4sG9utMI4PeR1WmHVzSYzr3bzC87ZWifQJ671o=;
        b=gorFkQNtmRjJN/BaOvjcDxjRq4krnesnP9CCrnv4j5Co1kAFMCqWgjn7JTnXm7K/ff
         xufHzcPk1DaSsVqii6bK2Dg56XLfDfvrTjy3I1fdp7UICHg7ZPMfUEHZfkMvoj+zDkFi
         JmDFVOUOesWz6cCAHRFmTYAQGXYAACDZcJDTRNL76UAcTttZs5kZ1hAs+8DGUnTUBwrB
         DUuXZgNrEEWUCbkK6j0qUHYUWsvUywJeRT3tQnRBimzBF761pv3P85iFp51gw8qfKuGd
         m0SzKKEjY6k4gu2tXfspZT1vV9AhnPdXnX+ZS0YuVFtzGxeLdc6fji9PDNU3TNmW7JmN
         13tg==
X-Forwarded-Encrypted: i=1; AL+hErFbb+1nkq43R7uxp69eJWeOv+QITuLJ8tizaqEphWki9wIJOjBrQ7fgQN+JM3nxCtL3aM/TZUQFVA==@kvack.org
X-Gm-Message-State: AB4q+uHVGxr+UDH1jJMN+HbfSI7NeP15WNkiawhGfjo3Adxhwfn/wgKD
	9UsweFAV+kaxFdw2f9Msicb5aunggCP2LlMFdYWkFE5H8+vu8tTWvc+fVSLp4vF4kPTwX3/DAbc
	23w==
X-Received: from ejbhb8.prod.google.com ([2002:a17:906:b888:b0:c55:9021:cc3d])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:80d:b0:c55:7123:77e3
 with SMTP id a640c23a62f3a-c55d1130236mr327826766b.22.1797020649112; Fri, 11
 Dec 2026 12:24:09 -0800 (PST)
Date: Fri, 11 Dec 2026 21:20:45 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAB5bHGsC/02O0WrEIBBFfyX43AHHxCTmV8o+6Dg2QrKxapfCs
 v9eyS5sH8+Fc7h3UThHLmLp7iLzLZZ4XBvgRydotdcvhugbCyXViErOsFcGZyutUNcEdtsOAjk
 PKpDRGIIRzUyZQ/w9q5+XJ2f+/mnx+hzf7aU7y6jMWU62rTZFCGrWVuMQ0PrlhuL/n5ejJL6dl
 bfEuYAPo/NGT67JL8/ZwkDHvse6dBIVD44kct8bO2pPE2mDMzrNwfW9wwk9KhKXx+MP34oJAB0 BAAA=
X-Change-Id: 20261208-mte-batch-thp-alloc-0842fc951ff9
X-Mailer: b4 0.14.3
Message-ID: <20261211-mte-batch-thp-alloc-v1-0-96b812f08912@google.com>
Subject: [PATCH 0/2] arm64: Batch MTE tagging on multi-page allocations
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>, David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>
Cc: Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Steven Price <steven.price@arm.com>, 
	Anshuman Khandual <anshuman.khandual@arm.com>, Dev Jain <dev.jain@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E7EF220003
X-Rspamd-Server: rspam03
X-Stat-Signature: omz5qecz6kk49tzra358644b8mtsdkfe
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797020650-36361
X-HE-Meta: U2FsdGVkX19cNStRYGXJQPcDsEz/ABAqod1rTxOa7POXtv/2szdD82AhS2SV7cOVtxsAkbcfCepQWCr8gVg0mBzhtv/7u1dIXapgECMHwG6vhykI5Yx0GBpTog0qYaN/77Cn0qvi8ppR0cmZYIEsbEdrvXC5mXerFBNswSQqvfxHjEAzC32emn8esZT/BIBMOefeQbzRryaqD/6HDxPDrDin/W5MPOfCrm9L2gCcyTfgLXmtks64W/CK7xhuqlbNbaKu7LkSN8A5xFqJUrmQRfXMWMO5IHutzuRAQcIzqOO/u59DqCSeV3jGypJ11StnVY5SimhhyRanQSrrnnytzU5wHIwijtx4pXiFnRqRtfG2TXIb9gS2ZStUbJZhre0xbPRC0LAFdmhlIiFXy0AZqWjbjQXMZlwmDpRD2SGdoldC9nCdWVtiOPp7B/KGErqL11oxE5viIunHq5EMyg0qIoEgbMnmKObtgaOFnaD7vixyc+KBBHUkZtZBURyMT3PKBFz4v9fnCiuVpr95UUiRig9gZ6gucCPeBdlxgCp/9YpV+xHHX9pIlFQG4SvKvaZ9bUKsM6XbmWsiBYSLq1u/SpRTSFVDmABlZsnlgAPgOhTxeYp2QlV5sR2OUqEM1BT9p1+1aWSSTjAbpVRDCM2IyhEcOuiUUy7LrykKvBSxcmCv+m8Z4teO8woSl5HlJrrARixSXKN61lVQMhQ4FsJ6fzRekC9ROX8/t3bLPTAYz87HtC+WPAQUFBaL25pYGtSoxzOcA9WgIsKEM74ZiA+hCk5JsDBjfDQueGwxKfDYZg78+6ZWX1pzkVXM/Mlb+fTcb+RO/cnOBuwBzOkjmRny6B+MFEc+6Cdr9HLZg8NDsgM9zcZorUzZRP7Tt717SgSoENhcN2+3G8ZKjRKQNrgpMSjilr2OWP7T9JtXJ5jwm3IVzz9NPNEcL/CsgNnQhJmwa9MG48acrQ80Nmjw7ev
 qofCjV5Y
 T86omOQ3GTcNJ1pYSV0GEUL7otP0996EmtNq+NxKThCx//UPK++QGD77U4OURIshs1yaWd/sOacHZsvazM/5PBjir8mi8p496YTs8WYCrGNOMSP0q73zXdRDVjuDBx19dp8yJHLI5gzxY7wSpZgD5Pz1RxS7DYjVsjUtE3TCste8MAG/oPE9Yi/bbs06fBGPktaBVrIulIxoapZXIIGd9u+IBpU4S2HlP3H315C0hdi75/LqyvU4UDTSeoMqAHQrVceEm/AAvl3aO3p1xyUWO/4rdvuA61wufEp+OvtFwK7wogyE9h1mMNmeN8P9eSy7yrUvDUuMEev8WLs3nlWIyU5ZoUtNK3kwuh/Yo307MTnI7nodYAWoyLCzC6CKkZd4eyCcZLflGx23E5gnipcI0gIMdAzZdIWQncSvaHDEHsj3PwmbfU/38CXJnG5NiDwa+5O3PsSp11GWTBY1cDp62tkKZRoDWxiTdka+SLEWjEk3Wc/JKLbqCKS/aJmqxZMctyNbU77UIfLPwOf9iLnyo4q9ukOqyVhO03TcVBm7TEvMO769Lfu6dZD+ZLrJis6po/7DNEtr0+pa3g9WAsQ9K5zqQr/f9hW5tGETPyKOGnGVmtqXB2tj3lfBMnnOdFv34TGANwJ4oDHLQq+uad5k2ipIDXdQ7eQ/1OH3TUup8zq6anHgEU5M2qc78vOxllgkNEqsm0WPM88IMZaZuqQPCvW1HslKggpuiVhTyMiAqGmhbOW/tKsGo4R1VzKUigdCksB0/UGT3wC/qxeTkZ2hZj6z5EFxZyEPFaZcLKDJFiXS2ElTvffuFkVx6uA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Based on my MTE page tagging helper APIs [1])

During the allocation of multi-page PROT_MTE folios with __GFP_ZEROTAGS,
such as enabled by [2] for anonymous (m)THP faults, post_alloc_hook()
invokes tag_clear_highpages(), which currently iterates one order-0 page
at a time: locking each page (try_page_mte_tagging()), clearing its tags
(and optionally its data), and immediately unlocking it with a barrier
(set_page_mte_tagged()).

As detailed in [2] and illustrated below, the constant interruption of
the multi-page pass with accesses and barriers leads to a heavy loss of
performance over an uninterrupted pass.

Since tag_clear_highpages() operates on newly allocated pages that are
not yet shared, this series batches the three phases across the full
range: lock all pages, tag (and optionally clear data) in one contiguous
pass, and finalize all pages with a single smp_wmb().

Future series will propose extending this approach to tag sync-ing and
KVM. As those deal with pages that can be accessed concurrently, I am
expecting them to be more contentious since they will increase the worst
case time spent spinning on the accessed page. For now, focus on the
straightforward case.

# Performance Gains

Measured on Google Tensor G3 through G6 (android16-6.12 with [1] and
[2] backported) using the same THP sysfs configuration, CPU/frequency
pinning, and workload as [2]:

    # '--prot' introduced by [3] and 'populate-only' by [4]
    taskset -c $CPU perf bench -f simple mem mmap -f populate-only \
        --prot read,write,mte -s $SZ -l $LOOPS

with SZ=3D2MB, LOOPS=3D200 warm and SZ=3D128MB, LOOPS=3D1 cold.

For good measure, I used order-0 allocations as a control group and they
remained flat across all configurations.

## Default (init_on_alloc=3D0 init_on_free=3D0)

With init_on_free=3D0, tag_clear_highpages() calls mte_clear_highpages().

Speedups of this series combined with [2]:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.54-1.58x   1.76-1.80x    2.62-2.69x   2.99-3.02x
  [G4:3]A520       1.69-1.73x   2.01-2.06x    2.70-2.76x   2.85-2.88x
  [G5:1]A520       1.64-1.71x   2.01-2.05x    2.39-2.44x   2.61-2.68x
  [G3:7]A715       1.60-1.65x   2.44-2.63x    2.49-2.72x   3.44-3.59x
  [G4:6]A720       1.76-1.77x   2.67-2.69x    1.75-1.78x   3.58-3.71x
  [G5:4]A725       1.78-1.82x   3.03-3.05x    1.77-1.81x   2.73-2.93x
  [G5:6]A725       1.80-1.82x   2.98-3.15x    1.77-1.81x   2.82-3.07x
  [G6:1]C1-Pro     1.84-1.87x   4.41-4.44x    2.19-2.21x   6.30-6.32x
  [G6:5]C1-Pro     1.89-1.96x   4.83-4.88x    2.33-2.36x   6.48-6.66x
  [G3:8]X3         1.70-1.94x   4.48-5.15x    2.18-2.30x   3.75-3.81x
  [G4:7]X4         2.00-2.08x   2.77-2.95x    2.62-2.72x   4.01-4.11x
  [G5:7]X4         1.94-1.98x   2.69-2.90x    2.64-2.70x   2.78-3.19x
  [G6:6]C1-Ultra   1.71-1.76x       ~         2.43-2.52x   3.71-3.81x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

Note that the regressions observed in [2] (e.g. C1-Ultra 2 MiB cold or
Cortex-X3 2 MiB warm) are completely gone, shown to be artifacts of the
unnecessary interruptions.

For reference, speedups of this series alone on top of [2]:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.04-1.08x   1.03-1.05x    1.27-1.33x   1.30-1.31x
  [G4:3]A520       1.05-1.08x   1.03-1.04x    1.25-1.33x   1.24-1.26x
  [G5:1]A520       1.03-1.06x   1.06-1.07x    1.12-1.16x   1.14-1.19x
  [G3:7]A715       0.98-1.12x   0.94-1.08x    0.99-1.13x   0.97-1.01x
  [G4:6]A720         1.09x      0.97-0.98x    1.14-1.15x   1.06-1.10x
  [G5:4]A725       1.08-1.10x   1.04-1.05x    1.13-1.16x   0.93-1.01x
  [G5:6]A725       1.09-1.10x   1.01-1.07x    1.12-1.17x   0.93-1.01x
  [G6:1]C1-Pro     1.06-1.07x   1.23-1.33x    1.07-1.09x   1.29-1.36x
  [G6:5]C1-Pro     1.07-1.09x   1.24-1.34x    1.11-1.12x   1.28-1.36x
  [G3:8]X3         1.31-1.55x   1.73-1.96x    2.49-2.69x   2.40-2.57x
  [G4:7]X4         1.31-1.35x   2.07-2.16x    1.22-1.25x   2.79-2.83x
  [G5:7]X4         1.26-1.32x   1.83-1.93x    1.42-1.46x   2.15-2.48x
  [G6:6]C1-Ultra   1.15-1.18x   1.67-1.68x    1.40-1.44x   6.11-6.24x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

## Tag-Only Path (init_on_alloc=3D0 init_on_free=3D1)

With init_on_free=3D1, tag_clear_highpages() calls mte_tag_highpages(),
which currently uses STGM.

Speedups of this series combined with [2]:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       0.96-0.98x       ~         0.81-0.87x   0.98-0.99x
  [G4:3]A520       0.99-1.04x     0.96x       0.89-0.94x   0.96-0.97x
  [G5:1]A520           ~        0.95-0.96x        ~        0.96-0.97x
  [G3:7]A715       0.92-0.99x   1.14-1.21x    0.71-0.86x   1.05-1.11x
  [G4:6]A720       0.97-0.98x   1.31-1.32x    0.93-1.00x   1.43-1.45x
  [G5:4]A725           ~        1.28-1.30x        ~        1.38-1.41x
  [G5:6]A725       0.99-1.04x   1.30-1.31x    1.01-1.02x   1.41-1.42x
  [G6:1]C1-Pro     1.12-1.19x   1.44-1.45x    1.11-1.15x   1.55-1.57x
  [G6:5]C1-Pro     1.16-1.33x   1.46-1.47x    1.22-1.26x   1.55-1.59x
  [G3:8]X3         0.90-1.00x   1.11-1.15x    0.88-1.01x   1.03-1.05x
  [G4:7]X4         1.21-1.23x   1.44-1.46x    1.00-1.05x   1.87-1.91x
  [G5:7]X4         1.29-1.35x   1.52-1.54x        ~        1.98-2.01x
  [G6:6]C1-Ultra   1.18-1.23x   2.31-2.33x      0.95x      2.40-2.50x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

To get numbers more representative of the final result I am aiming for,
I also measured with both the baseline kernel and kernel under test
including my patches (on top of [5]) teaching mte_tag_highpages() to use
DC GVA instead of STGM.

As shown in [6], this is due to STGM does not taking proper advantage of
the DSU and cache integration on early LITTLE cores, like DC GVA does.

Speedups of [2], this series, and DC GVA against baseline with DC GVA:

                           64 KiB                      2 MiB
                  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
  [SoC:CPU]Model     warm         cold          warm         cold
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  [G3:3]A510       1.00-1.04x   1.03-1.06x    1.10-1.12x   1.11-1.12x
  [G4:3]A520       1.05-1.06x   1.09-1.11x    1.09-1.20x   1.21-1.23x
  [G5:1]A520       1.03-1.08x   1.11-1.14x    1.10-1.13x   1.27-1.33x
  [G3:7]A715       0.83-1.14x   1.12-1.27x    0.77-0.88x   1.06-1.16x
  [G4:6]A720       0.98-0.99x   1.30-1.32x        ~        1.43-1.48x
  [G5:4]A725           ~        1.29-1.30x    1.01-1.02x   1.41-1.43x
  [G5:6]A725           ~        1.29-1.31x    1.00-1.04x   1.41-1.45x
  [G6:1]C1-Pro     1.15-1.26x     1.44x       1.15-1.18x   1.57-1.58x
  [G6:5]C1-Pro     1.21-1.53x     1.46x       1.27-1.32x   1.58-1.60x
  [G3:8]X3         0.91-1.12x   1.01-1.07x    0.88-1.02x   1.00-1.09x
  [G4:7]X4         1.19-1.22x   1.46-1.47x    1.02-1.06x   1.87-1.90x
  [G5:7]X4         1.26-1.36x   1.49-1.50x        ~        1.95-2.00x
  [G6:6]C1-Ultra   1.09-1.15x   2.37-2.41x    0.97-0.98x   2.45-2.52x
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[1]: https://lore.kernel.org/r/20261201-mte-page-helpers-v1-0-5aab4a7a7ebc@=
google.com
[2]: https://lore.kernel.org/all/20261211-mm-zero-thp-tags-with-data-v1-0-7=
503207c0d31@google.com
[3]: https://lore.kernel.org/all/20261201-perf-prot-mte-v1-0-4dc4e1da7460@g=
oogle.com
[4]: https://lore.kernel.org/all/20261201-perf-populate-only-v1-1-5053b83e6=
45c@google.com
[5]: https://lore.kernel.org/r/20261201-mte-page-optim-v1-0-322b9e4096c7@go=
ogle.com
[6]: https://lore.kernel.org/all/20261211-mte-page-dc-gva-v1-1-bd3ae7e5274d=
@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (2):
      arm64: Add helper for batch-unlocking of MTE pages
      arm64: Batch tagging in tag_clear_highpages()

 arch/arm64/include/asm/mte.h | 17 ++++++++++++++---
 arch/arm64/mm/fault.c        | 18 ++++++++++--------
 2 files changed, 24 insertions(+), 11 deletions(-)
---
base-commit: 012e4bc01e339a65dc7c59181b5efb33b171d12c
change-id: 20261208-mte-batch-thp-alloc-0842fc951ff9
prerequisite-change-id: 20261129-mte-page-api-f285a514f1ad:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-change-id: 20261201-mte-page-helpers-df6bd957ba51:v1
prerequisite-patch-id: fc2943d14606f01e9594700b3b8e616a4e66d1d7
prerequisite-patch-id: 87fc04e73de4eaf7d0d5ab4be5718e362dc47409
prerequisite-patch-id: 0925d5cf3e744a9d6a71462a7198cfea73bb737c
prerequisite-patch-id: 1ef6c57e30b209f30577f98d8e289e77977964ed
prerequisite-patch-id: ac81e5ddbba72ec8ea464c767aedc522426b62c2
prerequisite-patch-id: 1b3139b0bad170d61d8967218baf6ece07710e20
prerequisite-patch-id: 3a8504e0a14189c4ee1c580b96449657f809d78b

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


