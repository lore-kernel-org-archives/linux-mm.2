Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 163E6606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yY3q9eVi
Received: by kanga.kvack.org (Postfix)
	id 371346B05C0; Tue,  8 Dec 2026 01:08:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 348856B05C1; Tue,  8 Dec 2026 01:08:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25DBB6B05C2; Tue,  8 Dec 2026 01:08:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 05D996B05C0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:08:50 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F181EA0B19
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:08:49 +0000 (UTC)
X-FDA: 85519787178.24.C513DE0
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	by imf06.hostedemail.com (Postfix) with ESMTP id 01830180011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:08:47 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yY3q9eVi;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796710128;
	b=tFww6uJzW+5ZY7aAJX0jLadYnh8a9dNmJNGQaihfrE6HH+1HVLUIajCi07QbDiaglpERbH
	0jfQYrCaRuc+kenMvrUh/AYk4A/h4RwwgqJBCtxiSW4pPBNt42TTNPIz62fS1nCA+pT0NI
	WjlHbQTVV2MAwTkZYhQfrtLJgCvrDKY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796710128;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
	b=qv8ULCyz7Kgax22kamj30K4uJNNUOPYH/85ws0wlbs6C3E+xRQ6inTYxkm7zWtAMWQ2PBG
	Y1vfRZfsyyWcKr7+l2wfODDo7g/d/QeqQrKcTi35qRqJlARBHSTCWgBjuiuZ1gK2C7F5gW
	vJFfx2Vtv2sKMgjY6/YgzintbwbZ+wE=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=yY3q9eVi;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf06.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.46 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso3276955e87.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:08:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796710126; cv=none;
        d=google.com; s=arc-20260327;
        b=bLuH1Z8UtQd7HqiiXto4G5XrX/AuYkN9HjsVlQGgUcBxsvVV8HY2ebtwnIuajcKzK8
         0B6OzwbnuD8EBccvYGTQ2E72jtIhc4m5CJWB9zPDiCRqVUjmekf0a+Ppz7/g9kwlG2Ms
         /ZKUA9DaT/G0tnitcw/UdEWZHyl1LUdA8NLe9p7j4Cpgo8TPDPDQge9B112udWVe4hQz
         eUpwYdmukzmDNzaHWh2P0UUR+7FrSuEoYcE+tMCwAVADPpBzZhyGZd+iKD3PS68aVDxQ
         TgcbOWrOYczGuJbRJvtVyvcDarLITND2kgM6L+70swe45Z+A1qOTWl7tuvvIdTWu+Kt3
         59lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        fh=Z/0elvK4ov1w0mDNnG6whVHkHKboaCD0q9syD5ge+LU=;
        b=mCy5LrTHcTO/5gND+Ydrx07yxPHcEbthB6mp9nPB01wpoijI4DmDnAp+IkTNlYAqVj
         4kyGsA7BqsXF0ptW4+tfY515fjbcmvID1rUWcZmT/XHF/UHHRnqIbIlJVtsOZBtMoM94
         Jm1sKi3s2nLzpX3k6/1SBkaAIQjoRpTElLhtdTBs1llP6jF1UMrumm518jc1eNa9ADQa
         IyaxQ9PvPTCFFFwBSA7Tm8Uyc0I6Iyf65D2vZVosOwTKgCIOyrJcrrMLIEXL2m4aBNPA
         clbew1kgS8Uaq2yCCfurFckVLC9qp6ijCtyoPPRnXvMBIy9u2Lk60wP8DChsEVrzWTxd
         3fMg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710126; x=1797314926; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        b=yY3q9eViZXi300ftUHFzmdird9RRQuKROpnfX1EBD4aGaiQ/Mlotm+2rKK/6l09J8/
         Rm8VxS61bS8FgkD3wF9ERnRoxoteec4dzG/1m0yAtrozSaBOJUiopwzYWNguy8HyoTE2
         sekCQWEyIDPZbProMkQAZraLPumFJC32KaaazXZpFV6FS+ETAOE+QgkFlLIM+VVnJeYs
         pyDKrFN6SYjs78mhexMPtUp3isxBDB2FEie7+k+BNoY4yr4RO3zs8yYYzahIkDAlY5K2
         MpKfziX3yUBMsJCOJGZn/qvATSatzuprwWvqPuP4KzNL+IIMkPd5+zfl8INkgw01Nieb
         EquQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710126; x=1797314926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3u8He6MM8reFG2z5EpgJhryHrPtHRNuF9I3rNntovqE=;
        b=EfxN4JwcKD0srNCE9luWblUkZNrI71jIYUl9kCf89Cq8M6BU6hHaN0MaeeBN/BlkZi
         42S6JTFUhgICnQe5xr3w0S0Je3vVZFZbIziH0MKa+FbI0o+usRSP0ij4aXy6Atecfq7r
         jZWDbxN8fKEdwuWl1HqeMNvanE7bqqHw6LcFK6dphgKMo7jiFWqL3gbX/cbiij1Zs0O4
         evyTd3Hzq1+FOGYFfhUzemAJsVPNgQzjjlp7C+Q/yInVV0CwqoPXAE83zIo9mgw3OrAc
         eCGu2cwB5m+1BLp9VbFtCZls3u7uOjMlTteqhtvT4xZvzRbu5p/Nlc7Lg82GLt7yLQcj
         io1g==
X-Forwarded-Encrypted: i=1; AL+hErFM/7UHJAaWJHAsT2chWywRyUDIZbTkxsWVP4SEMLhVezTtxUlPPAszTjc69f8W4WC1T5GDM9gLVA==@kvack.org
X-Gm-Message-State: AB4q+uHh/uBRZW8E+vHtuJOm0h/n/8i7kjPM/xuVv01EZzCl/4I/YcsH
	1lQBNG5atoccKBZh/9dnUYpCnfS69dyxvmdBBB8R/obksZ3XK3vLRTZY9ga1+rJbkWh5dAB9EjO
	Ahrl6jz8CaUaf7kr9F9uOufbLnb0INkA=
X-Gm-Gg: AZFdTZf99/P7a46YTlg1UTk+1/yrQnSaLymccaXJKLsknFiqbQE7NPIzB5i83A/y2Vk
	cNXVJN/deXLBGpp6rYDyu/4zR0wb7v7LgLgBVCZfuPjvyewhdR09IekNO6DoaPr6LKp4/8x5bK4
	nGHa0R8PYppkit+SALszJO7R3UvOnbL62prGJaAeNF7uEJgu3HLhC0lSNjSn+ldt3Elg0KSaXgL
	SdSb82cqYxFUSEWNAmP0YfNNY0CnVmV7FQvNmu2TxQfMRRGXImayl/cpaf6ibYSPYWUv/tdSDtk
	ZHnsLAsTxGEC0F3HF2f4WRxYkHmki4SEfY8hv+agmnf8lqxBA/Mb0Ua+/ee2/U/aPrEI47fdEvf
	2EHcyyeP8hutTT/RvKFoz1Kuo1/DYNxKrh4gmFbLVrBf0IqiPDq45Zjw9cg==
X-Received: by 2002:a05:6512:1592:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3ab612837mr281839e87.7.1796710126302; Mon, 07 Dec 2026
 22:08:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
 <20261201053711.8090-6-kanchanapsridhar2026@gmail.com> <sashiko-outbox-244913@kernel.org>
 <axb7o1aDp4TF2JvF@google.com>
In-Reply-To: <axb7o1aDp4TF2JvF@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Mon, 7 Dec 2026 22:08:34 -0800
X-Gm-Features: Aa3M54rBH_2u0R9rtwmQomggdlI711EA1huC4GKVXSBk58jK_hFZfhaKyer_5q8
Message-ID: <CACpmpof1PBzZ61v3-seVbY2juFdVHYoyOwoXCbEarpAma91PPw@mail.gmail.com>
Subject: Re: [PATCH v5 5/9] mm: zswap: Store the folio's node id in the zswap_entry.
To: Yosry Ahmed <yosry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 01830180011
X-Stat-Signature: phkjf8bqpf7th9s5yucjrwk81irox7bj
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796710127-189593
X-HE-Meta: U2FsdGVkX1/KCqvcVh79edNFM+Xis8mDipym5nAkLyMP4bUnd84oS1DRuZtbUv5ChftgFrVkrroMpfjytt2sEzXnm4e5s110s4YnsjZpw3soGohrRnAYAAn709lFq2FAKugtJ8iVaYkpYCwkPZZ3hVx5DyupnyIRSjEp802VATM041TWxHIhaQMDa4QzoNxloy8mgA/FFjZPzQzWoujmFXspVuifFcdKm8vUSQCig8haMqiIOCLleIjDsCk3ZCZZtMt8NMIRAjfQ3xf4IVgBkYL0Vetghndr8Lhvr6rT4cNcckc8uyGyDKUEsdLlGe8IyWH1y1P5ytPkocs9QlNKikYc5RKNKHd8J2YHyQ8R26vDSKgeKEz7AXAAr5+rqbamT/ygEb+/NmfkrhTaS9YD3JBkLLRbJJKaJqDiNIxtRCF+Lgpx4EXSrasqBYBSJAn1tEL+nhRz5vILqszhOIcQ6vu9ayB4h3zoWlaYm3OTkCxkga+avIx5tVFmrL+A9nUtWZ6a+8HWylUaVcNCvOT5F7X+rx9bdjuyPOzEEgnO8Qrd4HKJKl8Da5BcLChLNg1Xi3hYB5EpDIHeFP+GJRBp70Ju6A61iKk0HYeIz9YVXOQixRCys2sjroLXUyhNPLdRiEQGotM/2L1VrGForpF45mMX+XdJuEDTdbV2EgwSpBdSkrFjVHact4DOCOPHxNvdW9HlyrfuP0mlflZQdMoRyO+0tLNK+puwgUpNbbnb+I6xYocOpvFrEmQ11X8hUquQalJjc07LdHqSzRepz7dQQNEKeW0YXYn8g1c5xqbdW0nML2RTQcVuD7DoiXEqtYqmY8oNwNdhC7ti7HGDSthDidzGdEPLP5e06HhaPGHj9A/XfPiTD+wFDxixp1FRHnmsAJSga23j4prRp9hWjQ4WpmeUHjzCEpuH4pO/2KLNQFJFnpqdPdCoJlgl0fyDqKJBCTaXrjtqqvvGlymI7Hh
 m0nWIH24
 AynOOi81OYIGeD4nmL2gMMomWyIkx8m9mjJTqjl+iuJJeoarBNVW1a7oAI2rpG2ena5IG/5I55y2pTEq/REbpyASGhd/UTGR+wpmAYi5dF05qBBEMN0cdf93zR4Yh8/I+R98xBcsB/MI4U/+zOUngY183iWKZem5dGKQXRm62tTz0UzQ9gv3m7nzcMrdQAaTVDP4m0cM9rPKoFLa5sQWCIKTuCi2K/9MQbFhAOsxi/G7YHol3C6E3/aVMJzaaaKv93lvXTz8yhOh1FicKNqxVEE4sqoYdaRPevgZQ05sFgAFUS8lMBYkzdB+YZcc7QwGioKdx320AhiFYAMewxE2sEezDip8QhGHjGF0ebPUDEIMmQ3T3h6brg6GJdS2y4ggveUQV+oPD01qDkJsVqxXRBh5nbXPjt2X6nWjf6VVSl0shLci7xovzobPSCX9io6AbqK19zyK+ccVUwmI9WkmyaKk+O3IraPMd0KLwKLVNQn7n8N53/1/scOBBKtHcXUI8R9NTablo4BEHE9rT088kjRCDddUWZ5RC3SPMXIkTqRXkgRHBNtB5LAirUfKf4etBBU72nfp7ZQq/EEC1Cgudm+xVLCpyw9wsVdwSIsTQ27iwJay5W+tkHdORExJNospHuGj3xKeuaWeIreMyD1j2yomkUCneY6uIN2EwqDruD+tKOC15/qWzwUTWCkokZv9gslCU3kTpMlDluKxg93ukInZl3A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 10:32=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Wed, Dec 02, 2026 at 05:38:35AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mm: zswap: shrink_memcg() skips non-N_NORMAL_MEMORY nodes in
> >   zswap_list_lru
> > --
> >
> > commit 3dca6b735f1c7e1dee1dc2d9901ad7cbacbdefc6
> > Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
> >
> > mm: zswap: Store the folio's node id in the zswap_entry.
> >
> > This commit stores the folio's NUMA node ID in struct zswap_entry for
> > list_lru indexing and makes zswap_entry slab allocations node-agnostic.
> >
> > > diff --git a/mm/zswap.c b/mm/zswap.c
> > > index 9ee20b576eff8..cdca497ef8dbb 100644
> > > --- a/mm/zswap.c
> > > +++ b/mm/zswap.c
> > [ ... ]
> > > @@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *v=
al,
> > >  * lru functions
> > >  **********************************/
> > >
> > > -static inline int entry_to_nid(struct zswap_entry *entry)
> > > -{
> > > -   return page_to_nid(virt_to_page(entry));
> > > -}
> > > -
> > >  static void zswap_lru_add(struct zswap_entry *entry)
> > >  {
> > > -   int nid =3D entry_to_nid(entry);
> > >     struct mem_cgroup *memcg;
> > >
> > >     /*
> > > @@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *e=
ntry)
> > >     rcu_read_lock();
> > >     memcg =3D obj_cgroup_memcg(entry->objcg);
> > >     /* will always succeed */
> > > -   list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
> > > +   list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
> > >     rcu_read_unlock();
> > >  }
> > [ ... ]
> > > @@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *fol=
io, long index,
> > >  {
> > >     swp_entry_t page_swpentry =3D folio_swap_entry(folio, index);
> > >     struct zswap_entry *entry, *old;
> > > +   int nid =3D folio_nid(folio);
> > >
> > >     /* allocate entry */
> > > -   entry =3D zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
> > > +   entry =3D zswap_entry_cache_alloc(GFP_KERNEL);
> > >     if (!entry) {
> > >             zswap_reject_kmemcache_fail++;
> > >             return false;
> > > @@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *foli=
o, long index,
> > >      * to an unrelated live pool.
> > >      */
> > >     entry->pool_idx =3D pool->idx;
> > > +   entry->nid =3D nid;
> >
> > [Severity: Medium]
> > Can shrink_memcg() miss zswap entries queued on nodes without normal
> > memory?
> >
> > Previously, entry_to_nid() derived the list_lru node ID from the
> > GFP_KERNEL slab page backing struct zswap_entry, so entries were always
> > queued on a node in N_NORMAL_MEMORY.  Now entry->nid is set to
> > folio_nid(folio), which for movable user folios can be a node in N_MEMO=
RY
> > that has only ZONE_MOVABLE (such as a CXL memory-tier node or hotplugge=
d
> > movable node) and is not in N_NORMAL_MEMORY.
> >
> > However, shrink_memcg() only walks N_NORMAL_MEMORY nodes:
> >
> > mm/zswap.c:shrink_memcg() {
> >     ...
> >       for_each_node_state(nid, N_NORMAL_MEMORY) {
> >               unsigned long nr_to_walk =3D SWAP_CLUSTER_MAX;
> >
> >               shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg=
,
> >                                           &shrink_memcg_cb, &ctl, &nr_t=
o_walk);
> >               scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
> >       }
> >     ...
> > }
> >
> > As a result, both per-memcg and global zswap pool limit reclaim in
> > shrink_memcg() will skip entries originating from non-N_NORMAL_MEMORY
> > nodes.  Should shrink_memcg() iterate over N_MEMORY instead?
>
> Can you please look into this and insert a patch before this one to fix
> it if needed?

Actually, Nhat has already given his Acked-by for this patch :)
I think it would be best to address subsequent optimizations as
separate patches.

