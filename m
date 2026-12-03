Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90760606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LxQPfrWQ
Received: by kanga.kvack.org (Postfix)
	id 239836B05B3; Thu,  3 Dec 2026 15:31:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1EB106B05B4; Thu,  3 Dec 2026 15:31:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B1BA6B05B5; Thu,  3 Dec 2026 15:31:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D472D6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:31:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9D1D616015B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:31:29 +0000 (UTC)
X-FDA: 85503817098.21.081A87F
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9D43C20009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LxQPfrWQ;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of surenb@google.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=surenb@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796329887;
	b=ECUicsDE8e2ESZoILi95mWbY3a7TeUeRW1A+F/yfynYXRqJRiMx+o3Njs1SC6NPSIjkQIg
	GrCFxazpHH1FDjJ77Ys3ophZQuVBDGjURtzHRinITCVXJ1nOczOXU08bbRzEWKvbtwBk+X
	Q/HBj2ubMd0Qqyf7PVw2I5PwGQZgVWU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796329887;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
	b=oWTZfGa0oDOrSluYm0c4okyC6Ox8F1Gvz6YUeYYTt5evXplzB0Gifb5NIERQkaz0O9LFoe
	FRQEZPq21X1FiytfBAYFKNjGBWhXvRp3o9WsT72PAwUzz1gp8RSQng7B+dcfbwd12uBXSL
	2zHtf4gUrdJF2bQQe2vtIErfGQErWls=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LxQPfrWQ;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf13.hostedemail.com: domain of surenb@google.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=surenb@google.com
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55df91cf1e0so49771cf.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 12:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796329887; cv=none;
        d=google.com; s=arc-20260327;
        b=WuJXuGEBP8mBjnP4/hWKJ3ZkpOwqVRElyXbsfxN1LFUQ3zAuKYqW763P//2zLHhnlR
         ipH5dDo+Ecp+immwkTiz/ySelR93p8rJviDKTFZYE1LnZ4Rq5l4gh6nLmdPiCXude7cP
         RJO/kfCV/mooJHACtWH5od3GJoldsg78PGlwqyf6JDDC3sPaRdec6STMyMMC4oFDtlF5
         yfgNNP9VP389ohWJOK4mriG9y7i+c+HZNwmkjJnOyfEQHsAHddh7I1iLDIaXn6NY95D5
         bTQVirLmPm426t0oVFDxVnQt9cF8PG6QBT1zHtCK2OUuKYoIetFPeF0nle0kN6fH2+Bo
         yHcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        fh=sOfgRIleQsMVwVT2DgZ8KIu58TpDKEKj2LREBnJBTv8=;
        b=swSqpVJ4JW6OMZqtIlLjMjem8BhfWPO2F9a5ivOPWv888h453ipj6+m7hhnFqHIepI
         y1cTPjwRNjyC5GxzACnkAY37a1NJ2sZZ0xITHDBzFU0elccn0ceBb/8M9sZ9z4FR+Z7g
         18M0RlNrQFHJelmYlYlXLRZd1Qy4HvfgHuWTjrHFBqzzwk+XIwsWmcESE0ov5vxAMZEs
         bBl6TeGoKiJtRrKOfWaegEUFo/5f10TV8sV5qOzxJv4RLpLP0z/Hm/ygGHYUZDTiKnsi
         6GGROPZZdhyyfN2bEYjXtXf8GjK/gsnOqlocU2EUlI7qFDO9jBgLc8/HFHxTX+PrYQgJ
         Xp6g==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796329887; x=1796934687; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        b=LxQPfrWQrcYELg6XX8C4k8wormnUgg0VmqqFe4ZBMQNAo1qTgAFYLJz5m5Ic/kykJa
         ob4ODv/ZZ/K4ddEmLDTmr0EBJmNJ1j8mSvDsYCK9kIz6pwKFgcUKGLqYxXU0/DTIpMqo
         nEXVUwc72nol+LSw4aTB99bchZJ2/r2Msh18DTkZaatsQjPTK2m3ywnSChQB8E2gINjh
         PBqg2DxMtCjL1M6/fHrgfuMohXuD70yoX4aFs5m8KPYl0DAgwN0c6QHLltLqQ/IYHIJJ
         xP9kwxjj+6qx1K3tdF42Nq/PymWWu9gWf6CHS1yUn55IQW947OzJtFfIUlXlJRgiLZHj
         Wh6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796329887; x=1796934687;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23H1U2P72U/UY7mebnSTp2cr8v2mSvDptFCecZV0KuA=;
        b=cCzilnTNwVNRqTNUQWKmpCwwgC1KX1h+wADHj9zdqHj/dadbdoNSZXFP3PDHi/psu4
         TLKct8iNMY8MGuhQKHUJR/L6EA6wKJx730i5EGdWrN2xKhxwK2HOden1QTksur7CisBt
         wEvyDWm3AVCR2kkUUvaGo15xNFw2q2NH0ev1CueBqcK2x7CNDfKbpHAOm/Su2F73PkWh
         DGx3Ydewzx1wo4pXNOJeahSEi2D+EVV1wwhQI+Yx7lGPJHvaxl/GZ/FF21n4+BZ1MU8x
         OLg8Y115SNvnNZmTC/1BLFj31yYAA6kVMIYlrkph5TjA81c3m2ZRtA8/l1EXGp8gFTug
         T4wQ==
X-Forwarded-Encrypted: i=1; AL+hErHt4YD5ExOhHunKoNt+FySKrzKtYVdIF3AECflls0GvAk4vrQIPtF3vG2f4w9Ygy/dQ84uxT+JXIg==@kvack.org
X-Gm-Message-State: APuU4Z+f6Je0vDr2ztzqEBAZUoqy+uxuo9UVg09B67hjMAk7OR9bJ+sL
	wdnHfyahDHjeLcdmfHSEQCFcuNqJJxn8QC3Q7zNyjBWyuJ3zuN8mWN2e2DtYLC8oA581LPkpq36
	5fO49KUmzpaNV0z5XTyOOftaaKI+frARIQzmoACE5
X-Gm-Gg: AZFdTZd6JzIkIkdc8xHgtpP1tO6/WF+42aAZeOwDKWcgeZLQ2QS9yt7rAkmE/cIyGnk
	JbdfXjAymk9gFtmKc1WeUJSEcjPz/LGGZo4wYWLbdA+FhUqMFJ6z7aNgEGIaEfJMatJsKL6JPfh
	EwcDrWIDDh/sQ3PGiQD0ctKqoVOSPkr42nw+mu/XfVuuXl9vg5FJ2PfmxH0aSVv9hTLfv5x+S6a
	6NcMql1QtPRd6/E5rc6V2VEbZT7ne4oVpfibbvIjI0wZeSf4ylNu9rZBlW1kQdKXFJYj6RYXYkC
	J6QuEkMgOgxZ4t/5GEqIlnPrlvay3UwTRuhQ1GlUP0IkZXmB5JJI5Sw88J47O1Z08yUyAo88eZw
	WC1ToxliTTlXTJ00/OV6Z1DeMWPw2vYz82Mr5yTBiDzuwUzTsfIshrO7pMleyTcjdyFnVTa2kh8
	Bg2xTnIt1Pg+FOdPTigq6ySIEuq5Q=
X-Received: by 2002:a05:622a:4008:b0:536:78de:775f with SMTP id
 d75a77b69052e-55e3406c901mr3397521cf.15.1796329885958; Thu, 03 Dec 2026
 12:31:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261116071325.263682-1-hao.ge@linux.dev> <20261116071325.263682-3-hao.ge@linux.dev>
 <CAJuCfpHOZS6mp_no3wKmU3-S4HKspnbriUw8Mwtxf3nmw0-pfw@mail.gmail.com>
 <CAJuCfpFv=sCeib+SDWJNW6oqbNnhT+m3YjnfKh8jNkquzuYORg@mail.gmail.com>
 <793d63ff-c48b-431d-8a2a-4044feb45721@linux.dev> <81b05a10-1b20-4132-8cc6-c71b88f21414@linux.dev>
 <b63bc354-0f29-49fb-84ec-313bf4283360@linux.dev> <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
In-Reply-To: <72aa22d6-9212-4778-9657-c52bdca3f159@linux.dev>
From: Suren Baghdasaryan <surenb@google.com>
Date: Thu, 3 Dec 2026 12:31:14 -0800
X-Gm-Features: Aa3M54oR41XV0ecuPFhwYgNHuyDr6aNwxKXfxTVIAgFhlbF4E0oYS8NKqxfw9oI
Message-ID: <CAJuCfpG=ukze-0tftJJAXhBHuVnRYkG18tXXygMM9rNBCTcaOA@mail.gmail.com>
Subject: Re: [PATCH v5 02/11] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Hao Ge <hao.ge@linux.dev>
Cc: Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Alexander Potapenko <glider@google.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, linux-mm@kvack.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: gy9hg8jfpxggzrzacpq8tnwrzw6ioai3
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 9D43C20009
X-HE-Tag: 1796329887-997929
X-HE-Meta: U2FsdGVkX18yH/MA+b4OAMn0YXabLrCDMPpIVwK/mP4HKoeP/l3SlIetOU4SIxVczkUi4ww93fjSB7bK3m11Uk3qaGOUVtLuq7g8p2z/PntIFhDczWf21WeuxzD+iWV1s8NEYeEqqyjeaQOrBHL3Sk5uPt0HqENzsdGjK57Yiuy2u5Lrsdy29chYZRsmSsSeFL7Cf7qbCmEoNh9dwPrd4NnnowiMY3pbKNdy2jEpK/+RJSRqWyIXbNEOKuGeTKiE/N11iLP2O2tRsDbYZ/wS7EToue1TSuVD1fLP/14tRLSJ8h5xXBFiD31u+dwNOaOyd1UMn9yUJRNHhpgjdJcrLkHhF+bVHJBU9p+6BUJH6MdN2fscdciaRYAMuDTIOHaJUnSln/wLjJ3IQkw3f9G/DpWWzis8ssV+yhmf3K3YI+4ljoQj9P5RLeStLo7yvf5Fl1ZEs7jMoH5V5w7utGTmGluOtWYKHzRuhGTPnaFJZ2rTxF0vRjaS0OIugmvY7N21oVEplK/eg+2dvBGXXC6GgHTmF2TREfek/MyDav/3NOhFcBw1tvoJ+eATllaBxW7k68ipN7oiP2ez3v4D1KlaBFeoHVJNiHv5O3MB31vLDCFQYG2aBEKCPUM1Tu/fWsmWVJ5ywmRGVRxheDc9mhR2Tae7kfumWF//vB1URtarp/xvB3pPGibtDOaSk9EC992GVcuxAGFZB/x2idRkAJkn2ypa5NaF7u7kq9etctY6yL4N+lQDII6A5S4ir9mIp3A5fI7GkDkRVx2/2wcMJh+QHxtSQXvMCUiAy/7d4whg2Jp4RQcZmMuNstlH1rygdli8q9X/bWlKnEJ7UOs9v7yheyNlZR3MIoVRAyLM/I7m4nQxF4JDI0VA8wzZqDXS4Rk5k5/KA8ZQ4oOG3xBwX8e9sZG0fHPCRgR6Ef6cVOnnA3FOU2C6DwnJYrHIy7bUxLL1Wx8uzdaDOrJsMe+79ko
 NFRb+Mod
 ucqNh7dD5npZdKXBzE9bOgZ6idvyaPppdmovx2wWMBO5lLJcBD6srd+k4+oIBKv7IqRw+UWi74j7viZgawi3IvtPjS5GYf5BsQ9uElQ0VL/k3Bwo5Z2K7Z71gbB3jXb26iTtOf4AR4eayx19FGdEiFxusOfGoSPUhdpVtTMx1B4Sbqy1efIUQTlxxInY7KGW48119EyryzaHhEXPJU+xtxdFzs40spi5itLqymuyV6ctCgfG64nWh6iVvaquz2qyD9KinnAT6KBkPBbbtrtybCB0w0ZPIjUZ5hm9X2U18c27b4v8hbCGKN6FqhAJvosWvmUl1NOACeIDC3IqQQbDiZESnRylYaXwDig1cU9TDhkZbi11R4xr+WYlnHdrmu73ytRUeoiwCvdrENv7rJ3kL6kNpSeJCr3OdZDZp8Q656RaLd4rtp3yYFYke7I+xvOVZVP2269jQPp85rOmoIe914Q25YYb8yWUWYoFM1U66OIdbdygrLxK0PH6a9zsZNrNrUKWkNhAAvbf2hXUJ3rp9AA44OHSBlGzNluM3clrRTnrxEcq3feSfpjhi6GGcbSYOVae7D98cAp/V/RFk/ljK5JQHdWx18RScItwk0fz0F4DgxW5XEff5X7M7L41Owcpt0oeeE8YZ6WDZdhKDEBiY59JkjUO3LBTxdAWqw09saJTu1KYfTGSiE8HWlSWZm/LM61dZb/aiNBj8TVI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 5:00=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:
>
> Hi Suren
>
> On 2026/11/25 16:20, Hao Ge wrote:
> > Hi Suren
> >
> >
> > On 2026/11/23 18:15, Hao Ge wrote:
> >>
> >>
> >> On 2026/11/23 16:12, Hao Ge wrote:
> >>> Hi Suren
> >>>
> >>> On 2026/11/21 05:49, Suren Baghdasaryan wrote:
> >>>> On Fri, Nov 20, 2026 at 9:14=E2=80=AFPM Suren Baghdasaryan <surenb@g=
oogle.com> wrote:
> >>>>>
> >>>>> On Mon, Nov 16, 2026 at 7:13=E2=80=AFAM Hao Ge <hao.ge@linux.dev> w=
rote:
> >>>>>>
> >>>>>> kmsan_vmap_pages_range_noflush() first maps the shadow pages and t=
hen
> >>>>>> the origin pages. If the second mapping fails, the first one is le=
ft
> >>>>>> mapped, and the callers do not roll it back. The next vmap of the
> >>>>>> same metadata range hits the stale PTEs again and fails with a
> >>>>>> WARN_ON() and -EBUSY in vmap_pages_pte_range().
> >>>>>>
> >>>>>> Undo the shadow mapping on that error path, the same way
> >>>>>> kmsan_ioremap_page_range() cleans up after a partial failure.
> >>>>>> __vunmap_range_noflush() only clears the PTEs; nothing has touched
> >>>>>> the shadow mapping, so no TLB flush is needed.
> >>>>
> >>>> After a second thought, kmsan_ioremap_page_range() does not skip TLB
> >>>> flushing. __vunmap_range_noflush() comment at
> >>>> https://elixir.bootlin.com/linux/v7.4-rc1/source/mm/vmalloc.c#L497
> >>>> says:
> >>>>
> >>>> The caller is responsible for calling flush_cache_vmap() before
> >>>> calling this function, and flush_tlb_kernel_range after it has
> >>>> returned successfully ...". There are no mentions of guarantees that
> >>>> mapped PTEs require explicit access to be cached. Please double-chec=
k
> >>>> if this is safe.
> >>>
> >>> That's a subtle detail. I've looked up the relevant documentation.
> >>> You are right, and my "no TLB flush is needed" was wrong.
> >>>
> >>> The Arm "Learn the architecture" AArch64 memory management guide says=
 it
> >>> in "TLBs and Changing translations":
> >>>
> >>> https://support.arm.com/documentation/101811/0106/TLBs-and-Changing-t=
ranslations
> >>>
> >>> If you change a translation table entry, or the controls that affect =
how entries
> >>> are interpreted, then you need to invalidate the affected entries in =
the TLB. If
> >>> you do not invalidate those entries, then the processor might continu=
e to use the
> >>> old translation.
> >>>
> >>> The undo changes the shadow PTEs, so the TLB has to be invalidated.
> >>>
> >>> I also checked the Arm Architecture Reference Manual:
> >>> https://support.arm.com/documentation/ddi0487/md/-Part-D-The-AArch64-=
System-Level-Architecture/-Chapter-D8-The-AArch64-Virtual-Memory-System-Arc=
hitecture/-D8-16-Translation-Lookaside-Buffers
> >>> rule R SQBCS:
> >>>
> >>> If a stage of translation is enabled for a translation regime that is=
 not out-of-context,
> >>> any translation table entry for that stage that does not cause a Tran=
slation fault,
> >>> an Address size fault, or an Access flag fault is permitted to be cac=
hed in a TLB or
> >>> intermediate TLB caching structure as the result of an explicit or sp=
eculative access.
> >>>
> >>> So it may already be cached by speculative access even if there was n=
o explicit access.
> >>>
> >>> For the kernel side,  Documentation/core-api/cachetlb.rst
> >>> https://elixir.bootlin.com/linux/v7.4-rc1/source/Documentation/core-a=
pi/cachetlb.rst
> >>> says that The "TLB" is abstracted under Linux as something the cpu us=
es to cache
> >>> virtual-->physical address translations obtained from the software pa=
ge tables.
> >>> Meaning that if the software page tables change, it is possible for s=
tale translations
> >>> to exist in this "TLB" cache. Therefore when software page table chan=
ges occur, the kernel will
> >>> invoke one of the following flush methods _after_ the page table chan=
ges occur:
> >>>
> >>> The condition there is the page table change, not whether the range w=
as accessed.
> >>>
> >>> Likewise, I believe flush_cache_vmap() is also required.
> >>> The sequence in cachetlb.rst is
> >>> flush_cache_range()
> >>> change_range_of_page_tables()
> >>> flush_tlb_range()
> >>> so the cache flush has to happen before the unmap.
> >>> This is exactly the contract that the __vunmap_range_noflush() commen=
t you quoted spells out,
> >>> the caller is responsible for calling flush_cache_vmap() before the c=
all and flush_tlb_kernel_range()
> >>> after it.
> >>>
> >>> The code will do:
> >>>
> >>> --- a/mm/kmsan/shadow.c
> >>> +++ b/mm/kmsan/shadow.c
> >>> @@ -258,6 +258,13 @@ int kmsan_vmap_pages_range_noflush(unsigned long=
 start, unsigned long end,
> >>>                                             o_pages, page_shift);
> >>>         kmsan_leave_runtime();
> >>>         if (mapped) {
> >>> +               /* Undo the shadow mapping set up above. */
> >>> +               flush_cache_vmap(shadow_start, shadow_end);
> >>
> >> Sorry, this should be flush_cache_vunmap.
> >>
> >>> +               kmsan_enter_runtime();
> >>> +               __vunmap_range_noflush(shadow_start, shadow_end,
> >>> +                                      gfpflags_allow_blocking(gfp_ma=
sk));
> >>> +               kmsan_leave_runtime();
> >>> +               flush_tlb_kernel_range(shadow_start, shadow_end);
> >>>                 err =3D mapped;
> >>>                 goto ret;
> >>>         }
> >>>
> >>> Thanks a lot for catching this, I learned quite a bit about the TLB
> >>> along the way.
> >>>
> >
> > Let's revisit this. Unless I'm missing something, the unmap counterpart=
,
> > kmsan_vunmap_range_noflush(), appears to be missing its TLB flush.
> >
> > Taking vmalloc as the example:
> >
> > vmalloc
> >     __vmalloc_area_node()
> >         vmap_pages_range()
> >             vmap_pages_range_noflush()
> >                 kmsan_vmap_pages_range_noflush()
> >                   installs the shadow/origin and flushes
> >                   their TLB at the tail /* flushed */
> >
> > vfree
> >     remove_vm_area
> >         free_unmap_vmap_area
> >             vunmap_range_noflush /*shadow/origin PTEs cleared,
> >                                  no TLB flush */
> >             free_vmap_area_noflush() /* area -> lazy list
> >
> >     ... later, when the lazy list is settled:
> >     __purge_vmap_area_lazy
> >         flush_tlb_kernel_range(start, end);
> >         /* no shadow/origin tlb flush */
> >
> > So unlike the normal paths, KMSAN performs the TLB flush when the range
> > is reused and re-mapped, rather than flushing it immediately after unma=
p.
> >
> > I'm not sure this is safe. Reading the documentation, this should not b=
e safe,
> > perhaps I have misinterpreted the documentation.
> > If this was intentional, maybe a TLB flush is not required here, but if=
 so I would
> > expect it in the purge instead, together with the main range. After all=
, vmalloc is
> > frequently called, and lazy TLB flushing is an existing optimization fo=
r vmalloc.
>
> Update this point. While the logic is shown here, this change is not pres=
ent in v6.
> I originally expected this to be relatively straightforward, so I've spen=
t the past
> few days working on it. The code change is not large.
>
> However, I've noticed one subtle detail about the x86 TLB.
>
> static void init_flush_tlb_info(struct flush_tlb_info *info,
>                                 struct mm_struct *mm,
>                                 unsigned long start, unsigned long end,
>                                 unsigned int stride_shift, bool freed_tab=
les,
>                                 u64 new_tlb_gen)
> {
>         /*
>          * If the number of flushes is so large that a full flush
>          * would be faster, do a full flush.
>          */
>         if ((end - start) >> stride_shift > tlb_single_page_flush_ceiling=
) {
>                 start   =3D 0;
>                 end     =3D TLB_FLUSH_ALL;
>         }
>
>         info->start             =3D start;
>         info->end               =3D end;
>         info->mm                =3D mm;
>         info->stride_shift      =3D stride_shift;
>         info->freed_tables      =3D freed_tables;
>         info->new_tlb_gen       =3D new_tlb_gen;
>         info->initiating_cpu    =3D smp_processor_id();
>         info->trim_cpumask      =3D 0;
> }
>
> On x86, when we call flush_tlb_kernel_range, a full TLB flush will be per=
formed
> if the range exceeds tlb_single_page_flush_ceiling (which defaults to 33)=
.
>
> void kmsan_flush_tlb_range(unsigned long start, unsigned long end)
> {
>
>         flush_tlb_kernel_range(vmalloc_shadow(start), vmalloc_shadow(end)=
);
>         flush_tlb_kernel_range(vmalloc_origin(start), vmalloc_origin(end)=
);
> }
>
> @@ -2447,6 +2448,7 @@ static bool __purge_vmap_area_lazy(unsigned long st=
art, unsigned long end,
>
>         if (nr_purge_nodes > 0) {
>                 flush_tlb_kernel_range(start, end);
>                 kmsan_flush_tlb_range(start, end);
>
> If the lazy region being purged actually exceeds 33 pages, we will end up=
 issuing three consecutive
> full TLB flushes, two of which are unnecessary. I still need to think abo=
ut how to optimize this,
> so I will defer this part for now.

Hi Hao,
Sorry for not replying sooner. I myself is not an expert in this, so
had to do my own research a bit.
I think KMSAN gets away with this by flushing TLBs during the next
allocation inside kmsan_vmap_pages_range_noflush() (even though it's
called _noflush it actually executed TLB flushes at [1]). I think this
works because KMSAN shadow/origin backing pages are never returned to
the buddy allocator; they are effectively carved out. So, I think a
stale TLB entry sitting around after vfree() won't cause aliasing
issues and in a normal vmalloc -> vfree -> vmalloc cycle all CPUs see
the new shadow/origin PTEs before the new VAs are accessed. Again,
this is based on my limited research and understanding. I could not
find any discussion about this on the mailing list to confirm.
Thanks,
Suren.

[1] https://elixir.bootlin.com/linux/v7.4-rc2/source/mm/kmsan/shadow.c#L264


>
> That said, it has been a really good learning process for me.
>
> Thanks
> Best Regards
> Hao
>
> >
> > Would you mind taking a look at this concern, or letting me know who I =
could ask?
> > This would be a good opportunity for me to brush up on my TLB knowledge=
, and I would
> > greatly appreciate your input.
> >
> > Thanks
> > Best Regards
> > Hao
> >
> >>> Thanks
> >>> Best Regards
> >>> Hao
> >>>>
> >>>>>>
> >>>>>> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vm=
ap_pages_range_noflush()")
> >>>>>> Cc: stable@vger.kernel.org
> >>>>>> Suggested-by: Suren Baghdasaryan <surenb@google.com>
> >>>>>> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> >>>>>
> >>>>> Reviewed-by: Suren Baghdasaryan <surenb@google.com>
> >>>>>
> >>>>>> ---
> >>>>>>  mm/kmsan/shadow.c | 5 +++++
> >>>>>>  1 file changed, 5 insertions(+)
> >>>>>>
> >>>>>> diff --git a/mm/kmsan/shadow.c b/mm/kmsan/shadow.c
> >>>>>> index 0c88d89bf0d6..212449db34a1 100644
> >>>>>> --- a/mm/kmsan/shadow.c
> >>>>>> +++ b/mm/kmsan/shadow.c
> >>>>>> @@ -258,6 +258,11 @@ int kmsan_vmap_pages_range_noflush(unsigned l=
ong start, unsigned long end,
> >>>>>>                                             o_pages, page_shift);
> >>>>>>         kmsan_leave_runtime();
> >>>>>>         if (mapped) {
> >>>>>> +               /* Undo the shadow mapping set up above. */
> >>>>>> +               kmsan_enter_runtime();
> >>>>>> +               __vunmap_range_noflush(shadow_start, shadow_end,
> >>>>>> +                                      gfpflags_allow_blocking(gfp=
_mask));
> >>>>>> +               kmsan_leave_runtime();
> >>>>>>                 err =3D mapped;
> >>>>>>                 goto ret;
> >>>>>>         }
> >>>>>> --
> >>>>>> 2.25.1
> >>>>>>

