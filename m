Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 473FE606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SGz4ul7a
Received: by kanga.kvack.org (Postfix)
	id 490C76B00EF; Tue,  8 Dec 2026 01:31:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 441106B05B0; Tue,  8 Dec 2026 01:31:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3092F6B05B1; Tue,  8 Dec 2026 01:31:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A93576B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:31:54 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A440140BE2
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:31:53 +0000 (UTC)
X-FDA: 85519845306.02.9253CE1
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9C78240010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:31:51 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SGz4ul7a;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.49 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796711511;
	b=T2tBmJq5HcC+tJh2UjxBCrNavNlUgVvDBZUjRz/uifuRBQSerUHdmm9nIuHLJGzHiDcC/5
	CGasRb9HSRgdXGSUmh2t94phszAC0nXDbYBLw+OYJQz+hw0DopCTpg48HhGuBpkEmuazhs
	gcBj1Qb9wuFODhw4depBeBwQL84zRPk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fPGOBbpt2LlcxfB7t+eV9hyDou90v1Zfa76boY7qgOY=;
	b=tyk/zfwnvLoRJXzJhuHRX5sqxhJiEVg/ImNI2wjZfW+cskdWoAxKJfKni2GDCiPvN9DcO5
	rvklbe194YhgycvAbYKvc4smu6Vvxb6wZcahmg4eR+S4x1jYrTlFDNnuwHt3M24Kqzdm2R
	cYIgyEyXx5OLtBIeE4OKVxe91EINI7k=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SGz4ul7a;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.49 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so522029e87.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:31:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711510; cv=none;
        d=google.com; s=arc-20260327;
        b=UP5VJoW8Lsrbqmw7zhrawM5P0ue7E/Lsfw14AxFF/N3HGJ9HCbx+XAAQyfFfmmMJRS
         Zpo4sNC5EOD0+qzY29bPT7ULvbcxKlDasKeUz8wTS8dEX2AQPNHClmv/hSzLWPaKo84n
         M+mDdGCwnOc9Khwg0pxIps22McMyAzKyF1peMv1VFu/z0Mb8K60JeQvQ8PwCtuiTB2jS
         I0kC4grU/RRghUTyxjK+B90QMYasGEdFhiUiEL5PwGkCfJeOB7OHM3N/BBB/t0St9VkJ
         5cDHknCGn9mnjTa93eAzS/6CLt2gNwCDhqYaE9/z1/pDE9Q3SV/4DhYjHuXPDFwe+0d7
         kMRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fPGOBbpt2LlcxfB7t+eV9hyDou90v1Zfa76boY7qgOY=;
        fh=joOReOAoa3M4bjJSUnhq26DL4/HVNHHCDbuKTisZkmk=;
        b=MrAvPQwcsFSm5fyPoa825I+dEsylZkJ3f/tnqHUgy9ehrl0jY6V6W3HOFaRrIOgp+m
         tyPgg9kzaywQWE0NQtHmddNTdD8P2Ndo3yGKen3YObVoBW4GsKChH5dJmtPua7/UdDOL
         kP6TuEQDXvbZCRc7+BHJ3ICzV72EIA3RylwATgujvkVyRdVZx5UOEV8Jq8jzymaJH//R
         gAtiJUcfr2LTkt7zjD44x5QRPT1i7aiaA/2qoJJylxOt4e2ezBGKvgCxqk3XRGgIMJaQ
         /SAjNofPFZlJKpp72aOXmglwBK4roktaU+bMGJ02AXCatqNdA2yHTbpvodP8IIt9E8cu
         vG2A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711510; x=1797316310; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fPGOBbpt2LlcxfB7t+eV9hyDou90v1Zfa76boY7qgOY=;
        b=SGz4ul7aFbjZQJ0zKkuupUYEaANqapJxjmbiXIlrjqhHxYDwmyc54tfyjdNjPooWcH
         Hh2V5zj3+E4bniqoX8Cy0j3zpdqjaKEd/wsynUTx33g0tf6UYjrxghe1hxrqvrBNdFqL
         B1fOF9yeSYAUa4Nyr5vlaNSNPoi219HpQplBLB6HzngeEiXtnGJBjsN+CUW0eeSxhdah
         m2TBdxmAK4qAkQHarCMnxSESFl591uOv3ym6/XF4c5ebGUz3QgjO38CUXVe6Nim+B2HM
         x5dXPvkzq/MLO5uUWOb0Cg+Qa2ABrYd1fL7gKA1dgef9KTvixgILm9S4Lsj94bnCAS2U
         0iUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711510; x=1797316310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPGOBbpt2LlcxfB7t+eV9hyDou90v1Zfa76boY7qgOY=;
        b=0b2btr5GIw9QyyBQHRxPNxT7jLlz2nvhoZRBWKiEcJ5dOxzZi6GUjrZ/3a8vn/40rZ
         rVrc0n9eN7ZVV2nzNhR+11ol72Md+NSXOVZ5GCqDBnGcdsw3yB0U3XpmhHIQT2jjUYk6
         P1BA00pUM0LVjfSr6Eyj4Uw4ZHc+6cNogi2QO1wvhjFFGEcMNoFDFAx9yrDXbL6TiTKt
         AOIzLKksxi+VsvhWqBRiz4F7Uc0xVEC1j2Yz4ubLWL1DYmSH3ApWin5mfxiWT0VFOv/4
         kv2XRMQ6JvrDMcDojx3zlKym9BPOojDa+Y8018e6K8PmxnWhi5iBIp3PtCHVDoQJigv4
         rUWQ==
X-Forwarded-Encrypted: i=1; AL+hErHJd5ZQgB2pkONIOpc4rFjcNImWp7XeJ7fWBhXxIZREdCxiSxQasVTq8wrt4dfNcjKk5FLo8/8dPg==@kvack.org
X-Gm-Message-State: AB4q+uEtHKPWx38mOaE8QhIXgfwRyM43FRZoZyvRfgkFfwWhrkXU2dO6
	dhQ0AdZt9aM786zqC64CdajZU0xGrT8QgUQz9IRePeCQGGInVxp2JGIb0tlfQQV1K/Ert6CHL34
	oZJChADJfruuWkjFXSj3RswDKioNioLE=
X-Gm-Gg: AZFdTZevMDaHF+4x78Eixw7qVAx+G6bAIWMDYt8rGlyFCaZRtrmV9RnZnciKAzgHDEV
	OntP/5pyzQtq47qHCjvJ8sSyvyRMMAJYDcBFTGxP4F4XsMoJ4KPIBp0X82r/IsYa66so9ZWMK7v
	62r/SwCAXxkHdro7UrlXb2HkgzR+cBaiVNvlOhhhsnO3c+oMgFfZCSPdQGDbhPIQE2Qi5oyzl9L
	Vz1/4P6MxCr0daG579B7ly/TljhZ+HBb0PidN1m2A+5jPzz4Rg/A7gFREyx3Ixc1n1w5BEzf+Us
	0BCQ90MJwdjZQTJ0ipv1BXdTlML7mmV8WxakYGsxNQowAw1BncmYQuP6FJAKsxAVEnyqxKAHb0T
	ZuUbyHL7zGOWsGD5GPDOFKJXLvzPv0YVFR0dp
X-Received: by 2002:a05:6512:683:b0:5c3:7f98:6dc3 with SMTP id
 2adb3069b0e04-5c38617443cmr2824686e87.36.1796711509721; Mon, 07 Dec 2026
 22:31:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-8-kanchanapsridhar2026@gmail.com> <axb-okm7HaiQK6N2@google.com>
In-Reply-To: <axb-okm7HaiQK6N2@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:31:37 -0800
X-Gm-Features: Aa3M54q9K7Tcq-AzTjsoT96GpSxEH5WSOs-x4cWgLyF-3_z1D5kh_C4a9lx4zeY
Message-ID: <CACpmpod92+_qbEPVsyygL00pasctSbx6fUoe-zSeDXEbC39xcw@mail.gmail.com>
Subject: Re: [PATCH v5 7/9] mm: zswap: Store large folios in batches.
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: h36cu7skfiasfk7144t4fir46ddgjf1t
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9C78240010
X-HE-Tag: 1796711511-708447
X-HE-Meta: U2FsdGVkX18XCVDKdet/isjq5uPd3PKcaAMK3D7mBpGR2Yd0sppfqNOafE9pfYxmmAhjmmhOoYRGxxdJo0or/+9Y3jhHOxvfT8mrEPbXVnn2blvXBpYcim+0YgAQN4q82VnYikA9IgSSB+AkN3qPRel/ZWIhV7ciApvcr2SyUQvLUyhPBzqTfvYHkskff6sVA3YMsxUxAs5l0CC1Vpfu45IT32AaK63X/pBngjfaElWLhQjiuTBZl9DKk+WzCKZ8oYh06ROKtsdKXt0NPP2p3T/48QRLYaNzZrqKNww06jyQJw7DDee/MQ2SnvvmQOEpLmscUlWoAhPZNMzyPhYjm+rnWVZon5jmeyR9+GuVt3WVsuhGmZzOxcTyvU1/SZgFD4FcNo97DVDT1kI5Ym91r4Y1xRZTqueqtlHNmTEAvvl2MD+Wx+nP+PZ3bPiaFjsvBTnmPRPa+cTiPNlW3vNtbu8lFiUR2dfTXwgppWLO/4R6JgK5LSsQN3Bi9EcMNglY/0ZvG3F2SOWE+2LCfc3BGutYo6DyB6QCzlBwNVVqIOcK/URGZr0TgMP39kFb7YJ3stMxbLC2gQfWCF7ML2uwJY8n+awrHxOulZf6fp1d77Iu02AZS4WpBYhiIO6XSjXmsXOlDpfle2JEwGUP0tqx1OJ3IJVTCj0HjOnP1O0dk1ttMxzZ8Sn+CYYU67UwuCdeknoutQjXvn3IFzW3g8fwZPle77JC4DNEHbAKwa3yS0qwJ9L28q4Cav4tDEVOtuJegkZV/kslDTlhbl4yn+YVtoBUIulVV1NCcFc4vQ+NnlH13ErRO6dBKE2nNJ8dSJVhBOIl1OBwQQ+N5jnaWT8S9x++roaAR/MTylYOZn0ZE+H5QnQVVo5pKoqVYSkzoHsXlrPlSu5HPrMoNJ9ZowpdwBdYqlHuHLOko65tVrGswuunL6RatajcaAUz7NfEblDE9EOqy/QpeqSWMr5q65c
 v147Wb5P
 p61JgmrpFO+imrSxWcCIHCZ0RQCZvfoYTPdp6HWYCiHe9eFQiOobHRsAgj02uY66Xn16vXgYNhuaceb4yrwsepARWHo1YZY+UAGkJ0uOR/u7seVn/WXznqq0GPTovT6DwgjWrVK8y9iblJYtFzcfjm1MkM5smVbCoGkf9y8+g7s4oEB/6+Ug8g9fdI2YpfEu3IBVIpHbOsEPgVfFq3XcTPL9U1CpQBI9dL5oNP45KsgIbm0P2RqhjxZpNQdOVsiA16+4HyfThVPV6EXbfD5kHmpI8n7euAE6XTg48e2VY4ZptMt/cEwNnsk/u7Rv7SPCnIXKonToq2XPfJ0GfRWxNqO77dHImqMDtUzfJFiZx9+mVzXFauZ+a9X5adzR93IM+QK4B7O7vsJwshWS9XpMNRKc7AoQ4XCcX3Ir2/RPW3LUs//cvSA1TXf1t7BSvJigsiYlB4drFGefQFKf9acwiNm+KZeGneZFdIpv0nX5pLPUaslJ5mgpc/oJnt5XpCZOgAGrxARVk8ED80fHkpLIW2staIImdxCIzPtYJZwPHe1gWszYnUr4/Gu35DtHiYdaD093vXfQsRYgO6YCXAcWueygBAXWOrRgpcak/FpZJxj9ED4m0QbsTqKRoVlbtH/q+9yRgYHcFkC5Ww+XtUt+a1Dtn/I+Pd3zVHSs+CHZS5OSqAka6Iyhw8AzIIvms3DUvUnnXthhqh9zRMsHrSi6G+Az86uB88Uno5cp5J9ac0zkWZHB9zSVuYiOAYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 11:11=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Mon, Nov 30, 2026 at 09:37:09PM -0800, Kanchana P. Sridhar wrote:
> > Use batching when storing large folios in zswap. A new constant,
> > ZSWAP_MAX_BATCH_SIZE is defined as 4U to support processing batches of
> > up to 4 pages at a time while storing large folios. This commit
> > modifies the "store single page" approach to "store a batch of pages".
> >
> > As part of CPU onlining per-CPU acomp_ctx setup, ZSWAP_MAX_BATCH_SIZE
> > compression buffers are allocated to eventually be able to compress and
> > store ZSWAP_MAX_BATCH_SIZE pages. This happens in subsequent commits.
> >
> > For existing software compressors, the extra overhead is the
> > the extra 'buffers' pointer, 3 additional elements in 'buffers' and 3
> > additional 4K space per 'buffers[i]': in all ~12 KB per-CPU on
> > x86_64. Only the first buffer is currently used.
> >
> > zswap_store_page() is replaced with zswap_store_pages(), which processe=
s
> > a batch of pages and allows for batching optimizations. For now, only
> > optimize allocating entries by using batch allocations from the slab
> > cache.
> >
> > Avoid repeatedly calling mem_cgroup_zswap_writeback_enabled() for every
> > page and only call it once for the folio, since the entire folio is
> > charged to a single memcg. Similarly, obtain the nid once to use during
> > each batch store of a folio. To facilitate this, a "struct
> > zswap_store_context" is introduced to keep function parameter lists
> > concise.
> >
> > Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
> > Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> > ---
> >  mm/zswap.c | 295 +++++++++++++++++++++++++++++++++++++----------------
> >  1 file changed, 209 insertions(+), 86 deletions(-)
> >
> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index c0c00696599b..acfb29f3404b 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -85,6 +85,9 @@ static bool zswap_pool_reached_full;
> >
> >  #define ZSWAP_PARAM_UNSET ""
> >
> > +/* Limit the batch size to limit per-CPU memory usage for dst buffers.=
 */
> > +#define ZSWAP_MAX_BATCH_SIZE 4U
> > +
> >  static int zswap_setup(void);
> >
> >  /* Enable/disable zswap */
> > @@ -144,10 +147,12 @@ struct zswap_acomp_req {
> >       struct mutex mutex;
> >  };
> >
> > -/* The compression mutex also protects the output buffer. */
> > +/*
> > + * The compression mutex also protects the output buffer(s).
> > + */
> >  struct zswap_comp_ctx {
> >       struct zswap_acomp_req areq;
> > -     u8 *buffer;
> > +     u8 **buffers;
>
> Let's drop this from this patch. I think it's only needed for the last
> patch, and I am convinced we need it. Either way, let's drop it from
> here to avoid blocking this unnecessarily.

I had addressed why this is needed as part of v4 code review
discussions with Nhat.

>
> >  };
> >
> >  /* Separate requests, so that decompression does not wait for compress=
ion. */
> > @@ -162,6 +167,7 @@ struct crypto_acomp_ctx {
> >   * The only case where lru_lock is not acquired while holding tree.loc=
k is
> >   * when a zswap_entry is taken off the lru for writeback, in that case=
 it
> >   * needs to be verified that it's still valid in the tree.
> > + *
> >   */
> >  struct zswap_pool {
> >       struct zs_pool *zs_pool;
> > @@ -226,6 +232,15 @@ struct zswap_entry {
> >       struct list_head lru;
> >  };
> >
> > +struct zswap_store_context {
> > +     struct folio *folio;
> > +     long folio_start;
> > +     bool wb_enabled;
> > +     int nid;
> > +     u8 nr_pages;
> > +     struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
> > +};
>
> Seems like most of these can be local variables in zswap_store_page()? I
> don't think we need this.

I actually think it makes the code a lot cleaner, and is idiomatic
with other kernel code.
Besides, it allows seamless defaults for "wb_enabled" through stack
declaration of "struct zswap_store_context zc", and setting
zc->wb_enabled within zswap_compress() upon the first occurrence of a
compression error in a large folio.

>
> > +
> >  /*
> >   * No RCU section is needed around the returned pointer: a stored entr=
y pins
> >   * its pool via percpu_ref (taken in zswap_store_page()), so the id ca=
nnot be
> > @@ -284,6 +299,8 @@ static void __zswap_pool_empty(struct percpu_ref *r=
ef);
> >
> >  static void acomp_ctx_free(struct crypto_acomp_ctx *acomp_ctx)
> >  {
> > +     u8 i;
> > +
> >       if (!acomp_ctx)
> >               return;
> >
> > @@ -302,8 +319,12 @@ static void acomp_ctx_free(struct crypto_acomp_ctx=
 *acomp_ctx)
> >
> >       acomp_ctx->acomp =3D NULL;
> >
> > -     kfree(acomp_ctx->comp.buffer);
> > -     acomp_ctx->comp.buffer =3D NULL;
> > +     if (acomp_ctx->comp.buffers) {
> > +             for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i)
> > +                     kfree(acomp_ctx->comp.buffers[i]);
> > +             kfree(acomp_ctx->comp.buffers);
> > +     }
> > +     acomp_ctx->comp.buffers =3D NULL;
> >  }
> >
> >  static struct zswap_pool *zswap_pool_create(char *compressor)
> > @@ -388,6 +409,7 @@ static struct zswap_pool *zswap_pool_create(char *c=
ompressor)
> >  cpuhp_add_fail:
> >       for_each_possible_cpu(cpu)
> >               acomp_ctx_free(per_cpu_ptr(pool->acomp_ctx, cpu));
> > +
> >  error:
> >       if (pool->acomp_ctx)
> >               free_percpu(pool->acomp_ctx);
> > @@ -778,6 +800,42 @@ static void zswap_entry_cache_free(struct zswap_en=
try *entry)
> >       kmem_cache_free(zswap_entry_cache, entry);
> >  }
> >
> > +static inline void zswap_entries_cache_free_batch(
> > +     struct zswap_entry **entries,
>
> Let's just keep this on the same line. Going over 80 characters is fine
> as long as we stay below 100.

Done.

>
> > +     u8 nr_entries)
> > +{
> > +     /*
> > +      * It is okay to use this to free entries allocated separately
> > +      * by zswap_entry_cache_alloc().
> > +      */
> > +     kmem_cache_free_bulk(zswap_entry_cache, nr_entries, (void **)entr=
ies);
> > +}
> > +
> > +static bool zswap_entries_cache_alloc_batch(struct zswap_store_context=
 *zc)
> > +{
> > +     u8 i;
> > +
> > +     bool ret =3D kmem_cache_alloc_bulk(zswap_entry_cache, GFP_KERNEL,
> > +                                      zc->nr_pages, (void **)zc->entri=
es);
> > +
> > +     if (likely(ret)) {
>
> I would drop likely() and let the CPU do its thing. I don't think it's
> clear this will almost always succeed.

The rationale is that in most cases, it is expected to succeed.
Placing the likely() will help the compiler optimize the code it
generates, per my understanding.

>
> > +             for (i =3D 0; i < zc->nr_pages; ++i)
> > +                     zs_handle_init(&zc->entries[i]->handle);
> > +     } else {
> > +             for (i =3D 0; i < zc->nr_pages; ++i) {
> > +                     zc->entries[i] =3D zswap_entry_cache_alloc(GFP_KE=
RNEL);
>
> zswap_entry_cache_alloc() is now only called here, and zs_handle_init()
> is handled in two places. I would just turn zswap_entry_cache_alloc()
> into zswap_entries_cache_alloc_batch() (i.e. pass in a nr).
>
> Something like:
>
> static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, unsigned in=
t nr)
> {
>         struct zswap_entry **entries;
>         bool bulk_alloc;
>         int i;
>
>         bulk_alloc =3D kmem_cache_alloc_bulk(zswap_entry_cache, gfp, nr, =
entries));
>
>         for (i =3D 0; i < zc->nr_pages; ++i) {
>                 if (bulk_alloc) {
>                         zs_handle_init(&entries[i]->handle);
>                         continue;
>                 }
>
>                 entries[i] =3D kmem_cache_alloc(zswap_entry_cache, gfp);
>                 if (!entries[i]) {
>                         zswap_reject_kmemcache_fail++;
>                         zswap_entries_cache_free_batch(entries, i);
>                         return NULL;
>                 }
>                 zs_handle_init(&entries[i]->handle);
>         }
>
>         return entries;
> }
>

I would like to minimize conditionals as far as possible, since this
is in the hot zswap_store() path. This adds 3 more conditionals per
batch of 4, in the "most likely to succeed" path.

> > +
> > +                     if (unlikely(!zc->entries[i])) {
> > +                             zswap_reject_kmemcache_fail++;
> > +                             zswap_entries_cache_free_batch(zc->entrie=
s, i);
> > +                             return false;
> > +                     }
> > +             }
> > +     }
> > +
> > +     return true;
> > +}
> > +
> >  /*
> >   * Carries out the common pattern of freeing an entry's zsmalloc alloc=
ation,
> >   * freeing the entry itself, and decrementing the number of stored pag=
es.
> > @@ -842,7 +900,9 @@ static int zswap_cpu_comp_prepare(unsigned int cpu,=
 struct hlist_node *node)
> >  {
> >       struct zswap_pool *pool =3D hlist_entry(node, struct zswap_pool, =
node);
> >       struct crypto_acomp_ctx *acomp_ctx =3D per_cpu_ptr(pool->acomp_ct=
x, cpu);
> > +     int nid =3D cpu_to_node(cpu);
> >       int ret =3D -ENOMEM;
> > +     u8 i;
> >
> >       /*
> >        * To handle cases where the CPU goes through online-offline-onli=
ne
> > @@ -853,15 +913,11 @@ static int zswap_cpu_comp_prepare(unsigned int cp=
u, struct hlist_node *node)
> >               return 0;
> >       }
> >
> > -     acomp_ctx->comp.buffer =3D kmalloc_node(PAGE_SIZE, GFP_KERNEL, cp=
u_to_node(cpu));
> > -     if (!acomp_ctx->comp.buffer)
> > -             return ret;
> > -
> >       /*
> >        * In case of an error, crypto_alloc_acomp_node() returns an
> >        * error pointer, never NULL.
> >        */
> > -     acomp_ctx->acomp =3D crypto_alloc_acomp_node(pool->tfm_name, 0, 0=
, cpu_to_node(cpu));
> > +     acomp_ctx->acomp =3D crypto_alloc_acomp_node(pool->tfm_name, 0, 0=
, nid);
> >       if (IS_ERR(acomp_ctx->acomp)) {
> >               pr_err("could not alloc crypto acomp %s : %pe\n",
> >                               pool->tfm_name, acomp_ctx->acomp);
> > @@ -873,6 +929,24 @@ static int zswap_cpu_comp_prepare(unsigned int cpu=
, struct hlist_node *node)
> >       if (ret)
> >               goto req_fail;
> >
> > +     /*
> > +      * Allocate up to ZSWAP_MAX_BATCH_SIZE dst buffers for all compre=
ssors.
> > +      */
> > +     acomp_ctx->comp.buffers =3D kcalloc_node(ZSWAP_MAX_BATCH_SIZE,
> > +                                            sizeof(u8 *), GFP_KERNEL, =
nid);
> > +     if (!acomp_ctx->comp.buffers) {
> > +             ret =3D -ENOMEM;
> > +             goto req_fail;
> > +     }
> > +
> > +     for (i =3D 0; i < ZSWAP_MAX_BATCH_SIZE; ++i) {
> > +             acomp_ctx->comp.buffers[i] =3D kmalloc_node(PAGE_SIZE, GF=
P_KERNEL, nid);
> > +             if (!acomp_ctx->comp.buffers[i]) {
> > +                     ret =3D -ENOMEM;
> > +                     goto req_fail;
> > +             }
> > +     }
>
> We should be able to drop this too.

As explained in prior code review discussions with Nhat, having the
dst buffer per batch page helps us break down the
single-data-multiple-instructions path into a
single-instruction-multiple-data paradigm, which has the benefits of
cache locality, compact working set, etc.

>
> > +
> >       /* Skip the per-CPU request when decompression can use the stack.=
 */
> >       if (acomp_is_async(acomp_ctx->acomp)) {
> >               ret =3D zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ct=
x->acomp);
> > @@ -904,7 +978,7 @@ static bool zswap_compress(struct folio *folio, lon=
g index,
> >       comp_ctx =3D &raw_cpu_ptr(pool->acomp_ctx)->comp;
> >       mutex_lock(&comp_ctx->areq.mutex);
> >
> > -     dst =3D comp_ctx->buffer;
> > +     dst =3D comp_ctx->buffers[0];
> >       sg_init_table(&input, 1);
> >       sg_set_folio(&input, folio, PAGE_SIZE, index * PAGE_SIZE);
> >
> > @@ -1527,90 +1601,124 @@ static void shrink_worker(struct work_struct *=
w)
> >  * main API
> >  **********************************/
> >
> > -static bool zswap_store_page(struct folio *folio, long index,
> > -                          struct obj_cgroup *objcg,
> > -                          struct zswap_pool *pool,
> > -                          bool wb_enabled)
> > +/*
> > + * Store multiple pages in @zc->folio, starting from the page at index=
 @start up
> > + * to the page at index @end-1.
> > + */
> > +static bool zswap_store_pages(struct zswap_store_context *zc,
>
> As mentioned above,  I think we can drop zswap_store_context.

I believe zswap_store_context helps, as explained earlier.

>
> > +                           long start,
> > +                           long end,
> > +                           struct zswap_pool *pool,
> > +                           struct obj_cgroup *objcg)
> >  {
> > -     swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> > -     struct zswap_entry *entry, *old;
> > -     int nid =3D folio_nid(folio);
> > +     u8 i, store_fail_idx =3D 0;
> > +     bool ret;
> >
> > -     /* allocate entry */
> > -     entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> > -     if (!entry) {
> > -             zswap_reject_kmemcache_fail++;
> > -             return false;
> > -     }
> > +     zc->nr_pages =3D end - start;
> > +     zc->folio_start =3D start;
> >
> > -     if (!zswap_compress(folio, index, entry, pool, wb_enabled))
> > -             goto compress_failed;
> > +     VM_WARN_ON_ONCE(zc->nr_pages <=3D 0 || zc->nr_pages > ZSWAP_MAX_B=
ATCH_SIZE);
> > +
> > +     ret =3D zswap_entries_cache_alloc_batch(zc);
> > +     if (unlikely(!ret))
> > +             return false;
> >
> >       /*
> > -      * Set pool_idx before the xa_store() below publishes the entry, =
or a
> > -      * concurrent reader could resolve a stale pool_idx left by slab =
reuse
> > -      * to an unrelated live pool.
> > +      * We co-locate entry initialization as much as possible here to
>
> Drop 'We'. Just "Co-locate entry..".

Done.

>
> > +      * minimize potential cache misses.
> >        */
> > -     entry->pool_idx =3D pool->idx;
> > -     entry->nid =3D nid;
> > -
> > -     old =3D xa_store(swap_zswap_tree(page_swpentry),
> > -                    swp_offset(page_swpentry),
> > -                    entry, GFP_KERNEL);
> > -     if (xa_is_err(old)) {
> > -             int err =3D xa_err(old);
> > +     for (i =3D 0; i < zc->nr_pages; ++i) {
> > +             /*
> > +              * Set pool_idx before the xa_store() below publishes the=
 entry, or a
> > +              * concurrent reader could resolve a stale pool_idx left =
by slab reuse
> > +              * to an unrelated live pool.
> > +              */
> > +             zc->entries[i]->pool_idx =3D pool->idx;
> > +             zc->entries[i]->swpentry =3D folio_swap_entry(zc->folio,
> > +                                                     zc->folio_start +=
 i);
> > +             zc->entries[i]->objcg =3D objcg;
> > +             zc->entries[i]->referenced =3D true;
> > +             zc->entries[i]->nid =3D zc->nid;
> > +             INIT_LIST_HEAD(&zc->entries[i]->lru);
> > +     }
> >
> > -             WARN_ONCE(err !=3D -ENOMEM, "unexpected xarray error: %d\=
n", err);
> > -             zswap_reject_alloc_fail++;
> > -             goto store_failed;
> > +     for (i =3D 0; i < zc->nr_pages; ++i) {
>
> No reason to split this into 3 different loops here, is there?

There is - that is the basis of batching.

>
> > +             if (!zswap_compress(zc->folio, zc->folio_start + i,
> > +                                 zc->entries[i], pool, zc->wb_enabled)=
)
> > +                     goto store_pages_failed;
> >       }
> >
> > -     /*
> > -      * We may have had an existing entry that became stale when
> > -      * the folio was redirtied and now the new version is being
> > -      * swapped out. Get rid of the old.
> > -      */
> > -     if (old)
> > -             zswap_entry_free(old);
> > +     for (i =3D 0; i < zc->nr_pages; ++i) {
> > +             struct zswap_entry *old, *entry =3D zc->entries[i];
> > +
> > +             old =3D xa_store(swap_zswap_tree(entry->swpentry),
> > +                            swp_offset(entry->swpentry),
> > +                            entry, GFP_KERNEL);
> > +             if (unlikely(xa_is_err(old))) {
> > +                     int err =3D xa_err(old);
> > +
> > +                     WARN_ONCE(err !=3D -ENOMEM, "unexpected xarray er=
ror: %d\n", err);
> > +                     zswap_reject_alloc_fail++;
> > +                     /*
> > +                      * Entries up to this point have been stored in t=
he
> > +                      * xarray. zswap_store() will erase them from the=
 xarray
> > +                      * and call zswap_entry_free(). Local cleanup in
> > +                      * 'store_pages_failed' only needs to happen for
> > +                      * entries from [@i to @nr_pages).
> > +                      */
> > +                     store_fail_idx =3D i;
> > +                     goto store_pages_failed;
> > +             }
> >
> > -     /*
> > -      * The entry is successfully compressed and stored in the tree, t=
here is
> > -      * no further possibility of failure. Grab refs to the pool and o=
bjcg,
> > -      * charge zswap memory, and increment zswap_stored_pages.
> > -      * The opposite actions will be performed by zswap_entry_free()
> > -      * when the entry is removed from the tree.
> > -      */
> > -     zswap_pool_get(pool);
> > -     if (objcg) {
> > -             obj_cgroup_get(objcg);
> > -             obj_cgroup_charge_zswap(objcg, entry->length);
> > -     }
> > -     atomic_long_inc(&zswap_stored_pages);
> > -     if (entry->length =3D=3D PAGE_SIZE)
> > -             atomic_long_inc(&zswap_stored_incompressible_pages);
> > +             /*
> > +              * We may have had an existing entry that became stale wh=
en
> > +              * the folio was redirtied and now the new version is bei=
ng
> > +              * swapped out. Get rid of the old.
> > +              */
> > +             if (unlikely(old))
> > +                     zswap_entry_free(old);
> >
> > -     /*
> > -      * We finish initializing the entry while it's already in xarray.
> > -      * This is safe because:
> > -      *
> > -      * 1. Concurrent stores and invalidations are excluded by folio l=
ock.
> > -      *
> > -      * 2. Writeback is excluded by the entry not being on the LRU yet=
.
> > -      *    The publishing order matters to prevent writeback from seei=
ng
> > -      *    an incoherent entry.
> > -      */
> > -     entry->swpentry =3D page_swpentry;
> > -     entry->objcg =3D objcg;
> > -     entry->referenced =3D true;
> > -     INIT_LIST_HEAD(&entry->lru);
> > -     zswap_lru_add(entry);
> > +             /*
> > +              * The entry is successfully compressed and stored in the=
 tree,
> > +              * and further failures will be cleaned up in zswap_store=
().
> > +              * Grab refs to the pool and objcg, charge zswap memory, =
and
> > +              * increment zswap_stored_pages. The opposite actions wil=
l be
> > +              * performed by zswap_entry_free() when the entry is remo=
ved
> > +              * from the tree.
> > +              */
> > +             zswap_pool_get(pool);
> > +             if (objcg) {
> > +                     obj_cgroup_get(objcg);
> > +                     obj_cgroup_charge_zswap(objcg, entry->length);
> > +             }
> > +             atomic_long_inc(&zswap_stored_pages);
> > +             if (unlikely(entry->length =3D=3D PAGE_SIZE))
> > +                     atomic_long_inc(&zswap_stored_incompressible_page=
s);
> > +
> > +             /*
> > +              * We finish by adding the entry to the LRU while it's al=
ready
> > +              * in xarray. This is safe because:
> > +              *
> > +              * 1. Concurrent stores and invalidations are excluded by=
 folio lock.
> > +              *
> > +              * 2. Writeback is excluded by the entry not being on the=
 LRU yet.
> > +              *    The publishing order matters to prevent writeback f=
rom seeing
> > +              *    an incoherent entry.
> > +              */
> > +             zswap_lru_add(entry);
> > +     }
> >
> >       return true;
> >
> > -store_failed:
> > -     zs_free(pool->zs_pool, &entry->handle);
> > -compress_failed:
> > -     zswap_entry_cache_free(entry);
> > +store_pages_failed:
> > +     for (i =3D store_fail_idx; i < zc->nr_pages; ++i) {
> > +             if (zs_handle_is_allocated(&zc->entries[i]->handle))
> > +                     zs_free(pool->zs_pool, &zc->entries[i]->handle);
> > +     }
> > +
> > +     zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
> > +                                    zc->nr_pages - store_fail_idx);
> > +
> >       return false;
> >  }
> >
> > @@ -1620,10 +1728,14 @@ bool zswap_store(struct folio *folio)
> >       swp_entry_t swp =3D folio->swap;
> >       struct obj_cgroup *objcg =3D NULL;
> >       struct mem_cgroup *memcg =3D NULL;
> > -     struct zswap_pool *pool;
> > +     int nid =3D folio_nid(folio);
> >       bool ret =3D false;
> > -     bool wb_enabled;
> > -     long index;
> > +     struct zswap_pool *pool;
> > +     long start, end;
> > +     struct zswap_store_context zc =3D {
> > +             .folio =3D folio,
> > +             .nid =3D nid,
> > +     };
> >
> >       VM_WARN_ON_ONCE(!folio_test_locked(folio));
> >       VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
> > @@ -1658,11 +1770,22 @@ bool zswap_store(struct folio *folio)
> >       }
> >
> >       rcu_read_lock();
> > -     wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(fol=
io));
> > +     zc.wb_enabled =3D mem_cgroup_zswap_writeback_enabled(folio_memcg(=
folio));
> >       rcu_read_unlock();
> >
> > -     for (index =3D 0; index < nr_pages; ++index) {
> > -             if (!zswap_store_page(folio, index, objcg, pool, wb_enabl=
ed))
> > +     /*
> > +      * For batching and non-batching compressors, store the folio in
>
> At this point we don't have batching compressors, and whether or not we
> will is up for debate. Let's keep the comment accurate to the code at
> this point.

Done.

>
> > +      * batches of ZSWAP_MAX_BATCH_SIZE, where the pages in the batch
> > +      * are compressed in batches of the compressor's batch_size. This=
 gives
> > +      * better performance than invoking zswap_store_pages() per-page,
> > +      * due to cache locality of working set structures.
> > +      */
> > +     for (start =3D 0; start < nr_pages; start +=3D ZSWAP_MAX_BATCH_SI=
ZE) {
> > +             end =3D min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
> > +
> > +             ret =3D zswap_store_pages(&zc, start, end, pool, objcg);
>
> Not a big deal, but I would split loop-ifying zswap_store_pages() and
> using bulk slab allocations. Ideally the bulk slab allocation change
> would come with numbers for the incremental gain.

Hopefully not a big deal. Also, previous versions include the
breakdown between zswap store batching alone, and with compress
batching added.

>
> > +
> > +             if (unlikely(!ret))
> >                       goto put_pool;
> >       }
> >
> > --
> > 2.39.5
> >

