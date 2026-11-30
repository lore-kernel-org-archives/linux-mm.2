Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18096606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 09:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHEiwDlZ
Received: by kanga.kvack.org (Postfix)
	id 0308D6B05B0; Mon, 30 Nov 2026 04:22:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F24166B05B1; Mon, 30 Nov 2026 04:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0FEF6B05B2; Mon, 30 Nov 2026 04:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B60156B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:22:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1D76D1A08FA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:22:03 +0000 (UTC)
X-FDA: 85491243726.23.CE7D1B4
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	by imf11.hostedemail.com (Postfix) with ESMTP id 464E540008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:22:01 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PHEiwDlZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796030521;
	b=dgmtrLoemupjjRX+0KEZYJVssZjLf+xwqjMH3enP3wdrQGM2etIgLFVsHtDenKtmP3Unob
	Uawym/VuGZh7vXlIPwLhXBmam6h70lDfbNTl5B9FKYg9nzheorD6BEgqqqsCuZ9yjrwnjY
	UASfcEcV54ki+Ek5SiYzvrK/CZCscO4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796030521;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
	b=dtzrIy0SHomNR9iqA/VepqVeW875r7i7B4QgAoailruEW7Apm481qdfZLrMQkFnvbBk2sI
	8LVm4f1VJah8NO5+vNN+ujPd8NUC8PJvRamo2NsOcplX0DFa47+1q9H0xmh8FJRhOJqCAr
	bjV3yJswzopHQsrtp8G74Ge/uRqfrMI=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PHEiwDlZ;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of lin2530632123@gmail.com designates 209.85.208.170 as permitted sender) smtp.mailfrom=lin2530632123@gmail.com
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adf87fc0c6so87542831fa.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030519; cv=none;
        d=google.com; s=arc-20260327;
        b=NZflVIXAH945FUGg0qly40VFb3KP5YWFWCbkLXICv6TWHiJ5wOqNWfZZoCwY6tsYGm
         ooAUlxBCt1UKU+X/tU85U55gIltPD9hw8cZ3CskZnLl9IhGO7uaNSUA3JZcsXl0GQlm8
         lHY6ignr4eb434tisZQ5tTNaOXEKVykSguMrzphRclFOMe62Bkm2DDpkVa4AhVwzfUj2
         Quo3ZSbRXPVEFPDc39vf5OFUThRodEHAiJx5eq1szfnV0ltcH/ckE9WmRHwVQJkpWi/t
         8mjP7WCH381RqHJhCB193KRJR41udUTXu92Ifwgs62SSg0E65nH+CPcqd3XmIVBzUu4e
         sSYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
        fh=6UthzogY9mXwXXAjBdGpanzuWQfNau2+q/bAq/D54Jw=;
        b=LKV5wswzekcIBhsaVBMXXSZQg+i81zMm1AoI2b5cMABNO4QLtuvBfduBbfAnNTX7vX
         y/Hs9smqL/ZzdM2skCXaf9jIMKoMYp+1tCmLfV9ZfiluLV2pceSqvYP6nC1W/gzhmTSR
         6paGnt5ldMQLzUiZb6wIym/W/pwKnmhMLQifF42c3NMnK5dvZBeKStKYCZXqj06Q7Q2D
         t+fogmIs3Z3BNm5Qazaw5bx2q89sPN/g3YMVP3Ej1qVW3DXB/z9y26C03vBZmEedQDP2
         J7j5G0wud85W6GbLw5BS1l7IiaMoYBbKyw6yicTEfQ/9TvVVdSuQVxbtIUPpQrEKDzCi
         uaAQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030519; x=1796635319; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
        b=PHEiwDlZUJDdekBfdNqJpE4A215SH+kgazAHi+jwZL3Y+qhf5W1s+z8jM2hj5Q2arC
         7KPL7CqcaTd8zaQVVwPQfgzdfJPdp5t0YwBfziJB7J8RqVwOL4KQoRA1pYMNZ5CngQ8I
         frE0BG/pxDTAgoTR73nd3skPaw+vXJuDQl+aOk6SsTPJZA0iVPyPgPoGTm9EMU21Mb02
         Vu9qNACafaODXB6ku8ScaJELVsC/8VN/1f2GcNnGn37M5P6UAU+BZPPTjyJwj/tHKAOF
         8p9g/RNLL2Ilt8yCML/Y/Px2CD9Gc52h/p5Fdrn1ceyGeOCDNrzlKtuuB3fDp2IRphpE
         hLtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030519; x=1796635319;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hjfUT8NLKzCVfjJ3feUgUw17wwA+4W63rPel9JQftM8=;
        b=erXZeGbguP4a+OLzCMGA5GVPVn4P3a1OWeWn5vRTgOpiYdz14L1AeZXLdyZkUsdKIv
         IlWsrKTGZWSGAVDNS2rsQM7+/C6P+yeo0tSljJoEptNJMtQXUZIhVKrsr1vtL3OCBFD2
         VPq/ut5/8cUgoRzMlERXemvKHVOk3a0Zhm6t//uV88/9WdfZQ005sM3oS85xOZWE+Vq/
         RTf10HVwjNHdiScwaCziKWmaghq6FLTZ2WyK8gw/S0Db5f6FCR7rndyICsyo5yVuBn+2
         MWmmJSInYZPKSgUPKIlXROIKXp8dSngg59D2H8bGipe9uGwuvoNvol3pd51/AKTCJ/wK
         KwJA==
X-Forwarded-Encrypted: i=1; AL+hErFKCLZStbSy3HpeRDmFlySaUgMJqK9WJiiz8sv+HjSwAV2BMffkTo5oarvYJf8ns4Nwp+tzCAoUbg==@kvack.org
X-Gm-Message-State: APuU4Z9z8Bz98bVWZBko0MQWh9DnWiGeqoJyYCLfvd1MpssRRi+FFU3u
	DJ9A+XXwBP5i03iZfZ4OvqlXvlcyE/eFqclUbuPrQxWDzWkI9B8u44+/s0k6iCNU+RDESH19dYi
	d0ldESyIPayENxjmHITPGEzibvAOzsO8=
X-Gm-Gg: AZFdTZecy6MaOmXnXedh2zoCRituoDbWnaSBxz8vAkUdvkPqwFgXRILeV4vr+8z8qBS
	TV/y2t7se8/mLbfvELjfx0DkpMpONusW4k5bmhssi6y1TfNlqvpdNrrDmmfyn8n7BGFz21kQy6F
	epCe+EKyVMHdtQPqecAMtsIsPh/7WMSk++HABS3ln1FDme+rdiZvwOrH5uYyLfgP7PuBUF2+Wgu
	9cxThcHZA/Rhy74t17VivpBZYMUwr3lDj0ZOhNU/xyDL8biyDFcFQupKmMRS2Q8Jjk5uP2PvwJN
	zRNqplM5S2KEWEY0CQRXqTTUI6y4t+LQiuAba5z16ShIBQyQIDmlQHh/vOvG4cWX8CsYMKl77gf
	P1kc629HITWYumSU1SYvdl4BThRWqiJ3u4haJ3OdNb8e+0kQzH+HUo3S+EJvkMIiNji0ogDvHUw
	iTTsOES/o2yqtqScP/fTmvNySZ978V
X-Received: by 2002:a05:6512:15a5:b0:5c1:4cd4:8bcf with SMTP id
 2adb3069b0e04-5c1bc813da9mr11271827e87.45.1796030519185; Mon, 30 Nov 2026
 01:21:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Chengfeng Lin <lin2530632123@gmail.com>
Date: Mon, 30 Nov 2026 17:21:47 +0800
X-Gm-Features: Aa3M54oYiasAWFmY84YHDe7fo5NCXbNQ1whs2j8GS6UqGCS4JmcHzhpBkgwgpbc
Message-ID: <CANGjgd=LeQwXaV0nH3wojMvZDQbBJV06jpGcd7BoYp9qzdEPew@mail.gmail.com>
Subject: mm/mprotect: testing a zero-offset fast path
To: Dev Jain <dev.jain@arm.com>
Cc: Pedro Falcato <pfalcato@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Jann Horn <jannh@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 464E540008
X-Rspam-User:
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: rc55puqyk1imrga8a7w75sgzui3yjknu
X-HE-Tag: 1796030521-503928
X-HE-Meta: U2FsdGVkX1/2Evjhq09EhY6dM3TlWXFDv4XBnwSG4dKeuyqkshUE4zl1pb6hmyXVjZeWbBdR7jd+14OATb+3XFuD31UMmHXtu+dkzphCZW9olOOfeQrVehkTZnZ0787BQKahr9VhcTo8mHSbBSdItikarEk0FT6POdnblGHOP48or/7Gta8iPeAf5l5rWQolHeNnCxaHj2mTj5nGWeZRWlFEHkIs9LjaCxHUSjf8I5yESL9aRcALpe9khBXIHYR0infciEgZB2v3lnqPRkh34hKdvlB2jnyqDfHtgRNOuJWQRK9y7TQAeI4smqxx0r5qVwL9CmeWDPC1KgBVwygdWPLqEjUxjJM5xaa78MpkJMF/DhRBQmUfqSzAz51q14Cf6t2F2C4wIOzZ+QXmXVaREoX/ThBNM8AM5MkoDN01G3JOe6YvI6oOwZhAtLcmGi+Ofrn8fpnhDvFMGDWGlyRFOpm/RtjR8Fr5S9+91zLOQtpcc9IawFDiwivlZ8CTfm0/tpEO6lUs4mP6CEBxCJoTcFdptfKDQwR8bS9XRsUXLX7JbaRA1pry2prlX/4bqGHl6nZEmEOPnawtOSa0Zb+tAVzI0GOX/tfycDk1xQdw9CKeE49jYWX/zyW0ccCvLoxSyppR6nOujo2u5cm4y2X0beur63oLfbbHarCYqxhzEpJGX6csyCw8ci5JRE4HcEDW5/g6XCEz9B+KJ4aLWCgnc3mS+wTEBgHoRyDqlblWkYHPIAEFOtyiI8x/Y0lFUp9kIHx4IkPUxAVIvKWc7qSIoNekX8gkbQUDSnD9nraBMu7jp5rTe+OF+zPzb+xW+kapRubYZ03a934VJNKAJWDPx3VRiylw02Fp4vOzDooqY8va//PYI8Zl5ooEsYXgEGWaa3EOdoNmnkFEh+dJNHds7B8hXWoCmHb77qRfL4lzr44DIzU00mrL6ay/A2qEYijZox0QtWLWKX235l0kfqt
 /uA+qaNH
 iiseOsKGpzlu6IEK57dNpINgrxT6N1dvDmtVRx2/xzL71xrrzxfHBwT52U8spLZlFI/y4OhfbvIpddttHAPRpsyFbPGFTGMgcj1rY7/YNi49Y4o+ldfiL658q6t9AJMpCnFmfnm2GqqJZtAIWQFZUQCZnQ+JqYJGbBJM8nWm654woGCBjmVI/T2qGF3g8w5W/OJJhEyUuIgyK+MzgDRupv7o0QRjx7d2EaHbluQqDAmKvK4GPsBilIFxzPezcCiejbxKeQMQf6gHOLzlO9Q1kN+xTMAKh6btDDAG3A+Cpx6TiBZx/Wnspp9vAgpO8ZX13RI89Vabr/92C4Vmx8Wqp6bv+uvXsxYgyQz0zpx4q6yOYhoQ4ikPt6IEtkR1z+a54Ucyjim10pVSjjyo2lBeeh/4PxqPGY1OxzFsNxfcq0beJqieGW9oohgxxIf0xIh0rOKB6XapL1oVU0Of62pCPgmIc38bmUoVPLu0yhx6jGHuiAsBQ2dRPkjpf3MYwAfYZocTwNbWj8ZehCogybH937lC8SultSimDpOvtcOSIr3LfTeeP4QhVXKxP68tNIxsa5p6EC2PRmVotLgmi5GGAA8ybA+lLvUNR+cbe+X1uEoW66YH/2xgXkCX6wA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dev, Pedro and all,

On bare-metal x86 (i7-12700KF), I tested mprotect() with the libMicro
benchmark used by MMTests. Before timing, it writes to a private
/dev/zero mapping to populate its pages. It then changes permissions
between PROT_NONE and PROT_READ | PROT_WRITE in 128 KiB requests.
In a direct-parent / cac1db8c3aad / direct-parent comparison, requests
took 8.1-8.3% longer on the commit than on either parent run. I saw this
both with and without reading each page before removing access.

To isolate one cost, I kept batching enabled on v7.3 and skipped just the
two pte_advance_pfn() calls in prot_commit_flush_ptes() when idx is zero.
At offset zero the subrange starts at the first PTE, so neither the old
nor the new PTE needs its page frame number adjusted. Nonzero offsets,
protection commits and TLB flush decisions are unchanged.

Means of nine uninstrumented runs per arm:

                                   stock before   guard only   stock return
  libMicro with read-touch,
    us per 128 KiB request            2.462113     2.377241     2.456938
  Separate 16-PTE fixture,
    ns per NONE + RW round trip      2669.41      2591.66      2676.70

The first row averages libMicro's default usecs/call medians from all
nine runs per arm. libMicro filters batches within each run. With -w,
the pages are written before timing. With -t, reading each page before
removing access is part of the timed work. The result is time per
128 KiB benchmark request, not syscall-only latency.

Request time fell by 3.45% / 3.24% (about 80-85 ns) versus the before/return
baselines. In separate observations, all 8,192 batch queries returned one
page and all 16,384 PTE advances had offset zero.

The second row uses another private 128 KiB anonymous mapping, with
64 KiB multi-size THPs, pinned to CPU 4 and with no page access between
the two calls. I separately verified 16-PTE batches in both directions.
Time per complete round trip fell by 2.91% / 3.18%. These reductions are
for the two tested workloads on v7.3.

For the native workload I used gormanm/libMicro at
976d502afaa2d9b919564d7fa8a08fec286dfc89. The single worker was allowed
to run on CPUs 0-19:

  taskset -c 0-19 ./mprotect -E -C 0 -D 30000 -B 10000 -L -S -W \
      -N mprot_tw128k -l 128k -w -t -f /dev/zero

The v7.3 comparison used this diff:

--- a/mm/mprotect.c
+++ b/mm/mprotect.c
@@ -127,8 +127,10 @@ static __always_inline void
prot_commit_flush_ptes(struct vm_area_struct *vma,
         */
        addr += idx * PAGE_SIZE;
        ptep += idx;
-       oldpte = pte_advance_pfn(oldpte, idx);
-       ptent = pte_advance_pfn(ptent, idx);
+       if (idx) {
+               oldpte = pte_advance_pfn(oldpte, idx);
+               ptent = pte_advance_pfn(ptent, idx);
+       }

        if (set_write)
                ptent = pte_mkwrite(ptent, vma);

I checked mainline v7.4-rc5 (fe6ff8d5d675): both advances are still
unconditional. I haven't measured that revision. I'd appreciate your
thoughts on whether this small change looks useful.

Thanks,
Chengfeng

