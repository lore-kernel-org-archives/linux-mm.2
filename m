Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00C21606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZR5AEBw
Received: by kanga.kvack.org (Postfix)
	id B25936B05B2; Wed, 16 Dec 2026 23:39:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFCD56B05B3; Wed, 16 Dec 2026 23:39:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A12526B05B4; Wed, 16 Dec 2026 23:39:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0D18D6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:39:19 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 035BBA763C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:39:16 +0000 (UTC)
X-FDA: 85552220754.03.11EF131
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	by imf20.hostedemail.com (Postfix) with ESMTP id D906F1C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:39:14 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iZR5AEBw;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf20.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797482355;
	b=rNVqF1rA0fD6byL0+Js+JOlByETz5l5TRDZFiKVJ3bD7o+NrvRSNpsGCMiARyNa9g3ZTip
	0UlppRDLu6S4F72kmPrFbX/cwCLRRaCqN98rps3hE9M2xu8B7WoiPrPHIDc1rgAj3KCh47
	LzoPvIW27x2pEKLH9JEfPrvWTxrBtvM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797482355;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
	b=iVs2huCE3BPOMqWlqntpNDHsIu9zt9x+3kL/wM6zDb1THr7T27XdFDWf3F+4Sw8TUF1Ft6
	JpqWUCtJq6C2NacKDO3iTWuQ6O0FieFnNyEorO4skxqcY/8RY0vWx5t4puLm4we42hgwjz
	VGVpRBRyY5vuth9LA8Pyq4Rcs1JGwps=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iZR5AEBw;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf20.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.52 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c51a145899so215654e87.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482353; cv=none;
        d=google.com; s=arc-20260327;
        b=FdvAqnBMSJkaLPdnAkf1daN45Qy7epM90IFdD5HgVo6BR9FTESuCrjoTJSp4PtA+QW
         Hfv0fUODPzwM4ClgkSvWK4DF4lpCwcNy0+XlmNstWIy14AgqeprrT+lmqc0MUcwGwjSb
         1VPDx9q/lBvA3Lhz7GLtr0HwxNMm6TOuHYvklVP4FaxxGSoeW/vEDoLZufgcQO1V8VDD
         RyN4PbQEt1qEeAgTWumhZCwr/C06SH/NdRzo1tC7Mq/1OXapCXYuOvfRhcbltPlMM/C0
         0ZgyCkntd1oHdtAkioWVQvOQTnvXJF6RKh16dLAJ9JJQMfMVua2BGcudJ7fBLHIp0Ko4
         EAkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
        fh=EKjXhbqwDuOwxcralUUPQeX/EfqwOKo4usb3kf+gc/Y=;
        b=O1xDLMddFvx7g36BPkcQzlHAY2RUrEKeI8cHnpbughancy6o5hPOC/Ged/CYsOiGsR
         qFajqkOnDC7uGT8ysx9za1mEw+h4s/tmZ2xa79Sq9kucgfd5pcYze4Ju6H5/1DJRmnFu
         FgmcoQOQmMnmkBTbDH2RSenyAeWuPFdaAuKMn3v06epHxdbXwzqe4WG8WTNZRnn5LU2A
         OE0efcVdXwB/ea/+BSz0FwJrwnOx4IdsVYa2VsThxauq9U3Qyu3341pY0cuBnZX3JLOj
         gCD8rnLooFeiC4jI/lXLaShgszxWXV3e+kD5BMUDpdSv8kjpHlxF6Yqqn3J/OK28hPZm
         Je/w==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482353; x=1798087153; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
        b=iZR5AEBw2U+y6ydDsuYLrgTUX0yGeSbYVY1G/QJfI7rYA3eXXsUVpUHVf6ZxBsTfGy
         c3g0DKHolBpWGJWXlJe4UAMUxLV6VQEBCJ3PhQe0XPe14A/CbA+nscVKUYxeEPIL6914
         MUgkZkutyT8RqtliS44tWBrcDTlw8MZS7TtpK2B5QkCP+9LyvKGihSk/HAZj1VcWWAqb
         iTtFIAnQuDhRNRv+edRsjE1VldhOkPz1xydB+qE7QNXw2fN5kSwZ1h4QykOd9zjHNPjq
         wNQ6tE55xLRmxkaUOCai/rQ3BuED3+HWdnvSW3f/7OYeFADFYPVriMbA81+CW8sv4cCZ
         +O2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482353; x=1798087153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
        b=sNhVNnSMk27KMzKNkglcPigCIUbMUBsQUtSsJQ7gCXJ7ejXdN9CdSt7oe+G9Dny7jI
         wbmds3CvWqLlS6MWPRKl2aOP87d+wJ5x/SWJLwRu9fnoWyP2AvEkatUOSeENNPjFTgn0
         F3Ls4JHbvdsayCdEfPjeUpVsV/KzvjzP8/ZFjPSdl7X7CVcf+Saz4leZmmludjyqGZAD
         36+Jp9BKLKXDLWMFeKa3oGV3po+dPOnK3cy31mt5ftzyAuegai4OJvEUg8xPAAUo7EZn
         Z68eRratsRIzR047XQ7SPv+yXvSjGtlqFK/lBdIUn0fXhh7Th1LQ962CLnrKUUCNvjs6
         FRTg==
X-Forwarded-Encrypted: i=1; AL+hErFW4qDQLFTPNtd0TWX5tceU6VzwOjFMk3Y80ahEM7J1+MDB2q0hza++aNyGKAkl3Cs4tSU0nJddnQ==@kvack.org
X-Gm-Message-State: AB4q+uE0X9+QaqIIcCeMtmos6f+uk5T/IsGnXC4bobc9qT8i90r3dvxp
	v9KpcfQkn28+8nyseZyuVANQcINIB/LkU2j/twUa+VI3lZi/UkUC71OHwX9IyynEJwT09KUE3Re
	EkxkmqIN2uptGTEuqvTvPVVWRCTZU/kk=
X-Gm-Gg: AZFdTZcSFiqaxqLlEW/I2D+OEi3LsCfT6Xk2XuzbilH7tD+WbvLhm6JtJc/QnwSRZAp
	mWtF3AKdFDWxj2E1nw7VFMVl+qcYKoCBEotteJdRmBxClIeV6JM+GqFH9oFv+zinXyQDukWJDLx
	Kn3QenpwHl+h934PgatHyTu99dBFXQTumxPKXAdzWcLuc18utUTmRYDXz/eYlNk8JqcVK/oGhAw
	EpCaNOBRkPLcXoHf2GWorwYmPo1sfxd7O/DsacWj0WwYseS7bdM65I1cv2eX3YM18ca0JyBJFe4
	QEmO+s4zRUDbdCfYZWK318kv06BE2oNYlkXtOLkLPCjTnT7JkvIVMyOfa9Vway4Qf46zicGlwmA
	fa9LNI5nUrx+og0e9KMmi7Tjv9tye/Z9z/MKFrvgZCSz+NhmSgtYpxLr/7eMUEfRy5BNQwkC3ck
	RVElk=
X-Received: by 2002:a05:6512:1242:b0:5c5:6b4:d822 with SMTP id
 2adb3069b0e04-5c55ad912d6mr130559e87.23.1797482352154; Wed, 16 Dec 2026
 20:39:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com> <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
In-Reply-To: <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Wed, 16 Dec 2026 20:38:59 -0800
X-Gm-Features: Aa3M54o8t38A18tmwnJqE42fQskRtYLALDkRRL5Mek_3qcN0_U46PWtRUb0_yxs
Message-ID: <CACpmpodD1_09RpxD1UaWc9kcnEyuBOBKBz2m0gzb0_WS0XKyDQ@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D906F1C0004
X-Rspam-User:
X-Stat-Signature: aizouxckowkuc7fpcfdybukmrdtt1q9e
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797482354-583649
X-HE-Meta: U2FsdGVkX182O3jdt/rIcrfPCwRUWKKpKRF5YKX6dkaubN33116yvquRGjJ5Vom2h4wktqj4/EdKsMAMypmljAECrURbDqKy+OxqjKmuQ924mNLerYg7JMqt3/OAfMxBiP9R2Lbqg2iLctaWlXC1sK5j4DWdiG3hoit8tNBohKXMT8RvIeYm5/OHMLgwM4noFno5vfuKpcsv2DspFTBP8z+eKlvh7AF6o4FI7YQsOH/P+dRuYjyDKoEX1U1ITTPhPqdHCuE2KaSWBDRNMQlY3YlDnqP0w5xdggipqvXOjMvzwh9VMVXwy77/dDfZaLwyuTr4iQpxeASHGGgDDqfS6v8DVWMIEpD7LW3me/E92I+DEQlL7RPpHVHU/Q8gmcfoEvO8Y0uI9jCr3WSJoGMCwy/Jc8LrPaFUzS6MkPpwlkTGBXzTTAV5VUBOjuA942NJhARpYsNAzu5wG0otGadBTMIZbBcvj/sSarKHONscdaaWOHQkUAL3+WNV1AIjrvY7z5ESR2A5kI+XwU88SDIdzpsPNe7NyAcu1S2hK8lz3S2JvEUJyhIh49z9WePM75v4D2OhDqZvFQUUPfjEC9EEop/FfO2SPRJ3W57gePN5fL+91u6tCOpxlrwgt8vrLyel1KVamvonWeqVIyc7eRfqzJNhCq91hD0LhTVw0DJHf81yqkuVG8Fy3B1FptZdBlrAvt1Zb4pyTgbdpliE96b3l1g8VMD3QtQOVh94dPl+t07ClqeavK8F0D+LiWniVE5omVczeemKkQUV1YKKW2FvuDRxxa4vtBa/u7rQsbH8GpTLJ+Us8X/qpfUgJBdU/QpVCZJ6gkDDDSGyWUGLVmIdynYyLWD364raelU+q501b8e0XwXmv5CaoCjhdeUGNIdVKfSaPJwN8SoHWwz6/HlOqtXeuzVK2wIsgpSElkSgCoXqQe6TS/5OggS34dUe1/DCQBngCEyRsWon59ugB6A
 y22MQI6x
 3Vf11y4ZfgsOjaouK57ZodDhQwc22INeZcwX+v5v3BF4AyH2OmzfCcU9IReYUJSQgdcUQus3EfEgOU4N01Hd/P0xk4oyak3+bYXjazm2u5C6nOQaEkPX9Q26N4BI2es+wnR/NftMLaJ7yQ9q1oD42lX3B9QBkQ5oTOuBcjD7XxaGLPL0nPAfM/w4QQKuEKeJJg1uxzdE41W6DyTzV+I8Dlz6WcQuyjCrn/egr3Ajt1v1Mt78bRf38OH+mZ7wvDr84pli9eHqZ3Tl/1U4ciP6odKYffI3BTDfZTEeLX3HsM0y92G6XQconVFB7WGQR+jFUDfLnlt2Ls1CD/CVc+ZiW5lGEZJW1js2NVVxuDKRuKz47GYCIwEQx7MzV/P1Y2i33wY6+QJ4VXpDbIeJBfY6mUPNOaK2ZGWMUGX1FdRlyHpeI6Db2nB+IVP/xzYGpmBUPURoe9I73aQX3ma6LeP0HcqJScoZ56QYOX77qMx7VjpFvc9zVN+oeuDS2K4HCWMKWXxQzXRE7g8KyivywEHxtPR9BVC+Rz2mN0DQ0mOXqnrw1YfhRUEfGcz9RpNdzUSQaeHY3OgINxHbptoKf4Gtxll8nC6jRgo7rGHMDWB0LrPLc3KHyCsAenLunjaQ4JazxLxaJGgs7aOGaCTIgaeyNmYP95U04hYnZKGwmcR9IzCcTqFJzgFNkaA/DPlPBx5fZBK+T4432DpVOkU2xNmiwtoxyiw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 7:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> >
> > v7: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > This series is a spin-off of "v14: zswap compression batching with opti=
mized
> > iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zsw=
ap
> > compression batching enablers. Resuming work on this series following a=
 gap
> > since v14 (January 2026). Please note that my email address and affilia=
tion have
> > changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail=
.com. I
> > have retained the original Intel sign-offs on prior patches for histori=
cal
> > attribution while signing off v7 of this series with my current address=
.
> >
> > Prior versions of this series unambiguously demonstrated the latency ga=
ins with
> > the new batched zswap_store(), that includes both, store batching and c=
ompress
> > batching, through accurate zswap_store() bpftrace measurements and co-r=
elating
> > this with the higher usemem30 workload level metrics such as Sys time a=
nd
> > Throughput. The bpftrace data also established clearly that store batch=
ing alone
> > was not sufficient for the latency gains: compress batching improves la=
tency due
> > to various optimizations such as reduced locking, compact set up of SG =
lists for
> > crypto_acomp_compress() batching API, consolidated/localized error hand=
ling with
> > minimal state unwinding, caching of folio's writeback enabled status ob=
tained
> > once, upon the first compression error on a large folio, for reuse in s=
ubsequent
> > batches of the same folio.
> >
> > The main focus of v7 was to address Sashiko's and Yosry's comments, and=
 stress
> > testing to quantify the performance improvements in workload level metr=
ics and
> > zswap_store() bpftrace latency incrementally, using usemem30 with the S=
ilesia
> > dataset [2].
> >
> > This was done using an Intel Sapphire Rapids bare-metal instance with 4=
8
> > physical cores and by running "usemem30", i.e., 30 concurrent usemem pr=
ocesses,
> > each of which allocates 10G for 10 iterations at scale under stringent =
2x memory
> > over-commit constraints applied via cgroup memory.high.
> >
> > The environment was set up to minimize performance jitter so we can und=
erstand
> > the system-level/workload-level advantages of zswap compression batchin=
g when
> > running workloads at scale.
> >
> > To summarize the main contribution of this patch series: Batching is in=
troduced
> > in zswap_store() of large folios: we carve out a large folio into batch=
es of
> > ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
> > batch. Moving the fundamental operations that need to be happen to stor=
e a page
> > to now work at the granularity of a batch offers opportunities to optim=
ize them
> > from these perspectives:
> >
> > 1) Allocate all zswap entries for a batch upfront; do objcg and pool re=
ference
> >    count increments and objcg zswap charging in bulk, for a batch. Comp=
ress 4
> >    pages at a time, store 4 pages at a time in the compressed pool.
> >
> > 2) Hence, we keep the working set for each of these core store function=
alities
> >    to be focused on a batch, thereby minimizing cache evictions and ben=
efiting
> >    from cache locality.
> >
> > 3) Along the lines of (1), we obtain the comp_ctx mutex lock once per b=
atch,
> >    compress the batch, store all pages in that batch, and release the l=
ock
> >    once.
> >
> > 4) Any zswap store functionality that works on a batch can potentially =
be
> >    optimized via bulk-processing/parallelized as a next step, to furthe=
r improve
> >    performance.
> >
> > Performance validation methodology:
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > Validation was done with ZSTD as the zswap compressor, with mm-unstable=
 as of
> > 12-12-2026 (Baseline: commit 596355856fa1) and with this patch series.
> >
> > These settings were used to minimize variation:
> >
> >  - All cores were fixed to run at 2.4GHz with "performance" scaling gov=
ernor.
> >  - Turbo boost was disabled.
> >  - CPU power-saving C-states restricted with:
> >
> >      GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.=
max_cstate=3D1"
> >
> >  After booting into each kernel:
> >
> >   1) Enable PMD mTHP (only).
> >
> >   2) Constrain the cgroup's memory.high.
> >
> >   3) Run 2 warm-up iterations of usemem30. Don't use this data for benc=
hmarking
> >      since sys time typically skews higher for initial runs.
> >
> >   4) Next, run 10 benchmarking iterations of usemem30:
> >      - Log these high-level metrics: Sys time and individual usemem thr=
oughput.
> >
> >   5) Benchmark summary data includes Sys time and Throughput components=
 from the
> >      10 iterations of usemem30:
> >
> >      - Total Samples
> >      - Mean Value
> >      - Std Deviation
> >      - CoV (Variance): Coefficient of variation (relative standard
> >        deviation) measures spread relative to the mean rather than
> >        statistical variance.
> >
> >   6) zswap_store() bpftrace latency runs were done separately, so as to=
 not
> >      allow bpftrace overhead to skew workload level metrics
> >      (Sys time/Throughput).
> >
> >      a) bpftrace script aggegrates nsec spent in zswap_store() calls.
> >      b) bpftrace script uses lhist windows: Much better accuracy than l=
og2 hist:
> >
> >         PMD folios lhist:
> >         /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
> >         @zswap_higher_order_folio_store_ns =3D lhist($lat, 10000000, 25=
000000, 15000);
> >
> >         Order-0 folios lhist:
> >         /* 0 - 500 us in 500 ns steps (1000 buckets) */
> >         @zswap_order0_folio_store_ns      =3D lhist($lat, 0, 500000, 50=
0);
> >
> >  All experiments were run without the zswap shrinker enabled, and with =
default
> >  vm.swappiness of 60. An LLM was used to help generate the benchmarking=
 and data
> >  processing scripts.
> >
> >  Validation platform:
> >  --------------------
> >  Intel Xeon Sapphire Rapids bare-metal instance with:
> >  - 48 physical cores
> >  - 190G RAM
> >  - 200G SWAP disk partition
> >
> > Performance validation with ZSTD on Intel Sapphire Rapids:
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  100% memory over-commit, 2048kB mTHP enabled.
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Workload: 30 concurrent usemem processes, each allocates 6G, and copie=
s the
> >  Silesia dataset into the allocated memory:
> >
> >  The original usemem creates synthetic data, which compresses to one si=
ze
> >  uniformly, which is not representative of real world workloads. To stu=
dy how
> >  zswap compress batching works in realistic scenarios, benchmarking was=
 done
> >  with a locally modified version of usemem that does the following if a
> >  --read-silesia option is set: it reads the combined Silesia compressio=
n
> >  dataset [2], which is ~202.12 MiB. After each of the 30 usemem process=
es
> >  allocates 6G, it fills the allocated bytes with copies of the Silesia =
dataset.
> >  Hence, we get realistic data being compressed/swapped out and swapped =
in.
> >  This helps to quantify the realistic performance benefit of zswap comp=
ress
> >  batching at scale.
>
>
> Or, can we try something else that's not usemem.
>
> Usemem's access pattern is also highly synthetic and simplistic, not
> just its data. It can show worst-case overhead - I use it a fair bit
> in my vswap testing - but for optimization I think it's not very
> relevant... Sure it improves per-zswap-store operation by 1%. How much
> does that matter?
>
> Hmmm maybe some sysbench, kernel build, or sth a bit more realistic?
>
> (I thought I saw kernel build, but I can't seem to find it in this versio=
n).

Hi Nhat,

Thanks for the suggestion. I will run sysbench/kernel build and share
the results.

Thanks,
Kanchana

