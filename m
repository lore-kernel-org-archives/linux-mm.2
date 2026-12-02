Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8682C606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nSRCFsRH
Received: by kanga.kvack.org (Postfix)
	id 96C2F6B0628; Tue,  1 Dec 2026 23:40:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 944276B0629; Tue,  1 Dec 2026 23:40:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 859B56B062A; Tue,  1 Dec 2026 23:40:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4AD716B0628
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:40:53 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 90EBB1601A4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:40:52 +0000 (UTC)
X-FDA: 85497792744.10.FEF5D02
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf09.hostedemail.com (Postfix) with ESMTP id 8F9EA14000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:40:50 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nSRCFsRH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796186450;
	b=V7uIBkJsdBFxWOx3D97n7VQestRv+eHV0NHfEmrGiZpITYJ5GHcA8f9ltO9ksD8wxpKuxf
	gXAZy7CCjZCbJ6C7E1ki4kej0URWZ4WxzWKRDmcf/zJ5u2zlfIgnsQ+JLWyLH24vL1QBPe
	Lv+OM6TwZlbBSj7d9EyvM37ZDlMWdak=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796186450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
	b=w9gWs2CoS7dfPhSzuQZy+Fe2/gxY71QNftm488YCLaQ9d2XflKvFIRe5xTIJhCE3alk+WG
	TPb+TDWbvbXlnaKesXswHx6Tymf2jGJmYUHesiISygoqSfme1FBK8mVI02xUeJqtrxaocD
	XwW+w1bvVFyCXZq6VrDmmbbjyMCHVfk=
ARC-Authentication-Results: i=2;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nSRCFsRH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf09.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9603785f8f.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 20:40:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796186449; cv=none;
        d=google.com; s=arc-20260327;
        b=OC0dHrgQ5d5bGoFoLjvNGFLHNHc56s+rNk0DRAG0EBbiHLUILf1zpkjZcD9plG/Mh+
         dZ3/XBGEJ19M8ZaH40O+3j7B4rmzr1f/j+BpQGj+BBjPSk4Tueg4gDxxhGpzG6BKuF5u
         r7eNvpG5gORb2IAH5dbXE5nLLvYtQW3CmCy5xjt+XwN+PgUMZMWn0qpo2sdPYOHHlsSZ
         P3OE+p4EN0x2rX/mkms6LNTRxAJn3ENNyPVoBpWQNb4EMEGaQZ8tRw7/5zn7QWfw/YES
         Q5+nhFlMwBEreF/roz+8+jP+qFiW+nqeUishqAxvmfYPhEy75wYDWsr1pneayszNyttE
         PG7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
        fh=x43wREBCYMullpOtakNvIzIKF6bD7PGFmydpbNEdmq4=;
        b=GI+H0owFUH+0iEBgnuVSSAMglZsiRSWXh7ROv2SnlFcP5HikuWaiGcsNQbJEFH39ft
         +45I75a0zxnOKCIPMmI2qriA4enHbzusPlcarOCHElPl3Hualup53/1/yOleU0pV6zv7
         EUtvw0qfteeOXuAMjAfaGD90SlIGdidu4l1GTlHTTXh33J6pcu31HK876a64kiuMzcCl
         fGNrGRKzSXVTHG3w8ElNhKAzUToOb/MK/eEITDO9t71cNqDg2s7yGmkYFAzLXauXSrwD
         ItvLd+J0Ps2pWdBlkhSyaZWncJHvwBt1wztv2iMlvALL8g8rtBLbz0E8GLXiOcxVSVvC
         ZWNg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796186449; x=1796791249; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
        b=nSRCFsRHde7ddlmnhoLHmHtDxExH11yKNQlB+iq9//9N30aktaJHw146ZCnoYyFcBs
         ZlWvfivvDti48z9Hkk1bYEHHrNEkIbT2sLeJX5qDnztfu63eXSwI72n01vTQfqI3MAH4
         vZVS6zKZfFyGg/1zX7k0YM/FX5LeKFRAINCVcgintLHpOgv2oGTMGnoWV2U/BNjKeXpL
         PdfxsMWOUn4l5fc3UIMRP57pujtmDJEGZfgsGIzeqcN1KuiSwLWh4v7CXHI+DKwOq7eT
         3llPGlEY8Avm9Mdb019q/Sizg5LfrDGH9dQnRDzLLHkXy6vs5m8Q+SWna3t5D83sEQio
         nN7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186449; x=1796791249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rxOMSInuv8n2t9NvLr9yFfxf1j9vcEDbvMMcA+4lek=;
        b=VAcTqkvkSHfVLWYh48sAm8e4MvOY//mNhBO6U+6wK1A6d8DZ9QwGNUkBXeLadHYVze
         sL9I3LwUBrUzBCYhj0eIOlkQHrkx37kM6hgbGunKZ/F/jywjoJkkix4yPPud+eV55t7+
         x5BKFwnmNpndg5/0iqAdCmJHv/cCabMwf5NzQ1c/JRT0sh2kLcxKsoY6SD/nfaYpIQnr
         wUZZxczdEHhPTOsxw42EOnpjSU/rtjCiuJ5hW+x+dHyw/4PvRQE2IK3wegXjkgT3VUYg
         6b5ALKEWovopYUvJf1q5MIWj11GkePL6ad5h2llbcysQO2dKlRzkBcUgBn13nKpZshp8
         jW1g==
X-Forwarded-Encrypted: i=1; AL+hErHBwW0OgmSelJbZNbUIY1dXeoAGxRkhzBxqP6jqYQT3FxtloCx4I01Ao4yZesTlR6mOYa+Yhw32QA==@kvack.org
X-Gm-Message-State: APuU4Z+l1JhB0LTfK1Y/8I14eO3ZTTqtCWgjcHL0vZd8A9k/Zu8iToZW
	AGz7TAQ2UNQRPo5ALHdDM8dEaHm8ErfvG8jcPy18i0jLBL8vn+gWEP3oSI5xl3IQ7BOPJvfuZHE
	cBCEUsaLTativUgGW9E1FobpR5SuZWpA=
X-Gm-Gg: AZFdTZd+FssHfhkq4+6hqbGIK4QpCEkmsxsqrEE2xf3yTF3K88Mr2DgJWfc4TiggWhi
	YEPg1KygPooDK2zRl9cdrOfxLcREDfI6zbBrGRVZHJFAJ70b8IskDoD9mPYcI0XnVAu/OptXlQL
	HofTUE6rr9HOFZLrlGCL3ngTUxRg/ECnGdj1rtA5zKTs+G9V0eaMtclEANtDA0/VYeGp39e9zY9
	U7eSG79fR/1wJoFa0L/r+f1OQui9+dCnE6EnSkWQtK3nk/oyjpsrowLItuGi3zwwq6hO9trQnQp
	jGHde4lmWo5FxOQ6IEw+kBxR5BCU8y8LcSrlvLj9d6yTKBN3BVMorauke1mecZIcxcWD1XZ2JfP
	M1jhdTiGiN2f9epsl0EEs6Zco/WeNmlp2fCN3qkN/jlGfXuqg8LLeuUNQYJjL8xVypN22cj3xIR
	Gx5db4JDw24G3SQOVN6VkSMMlh5w/ZuTW8uf5ETaGGA9cBVX8vgmBf
X-Received: by 2002:a05:6000:989:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4abaab6344bmr76190328f8f.2.1796186448787; Tue, 01 Dec 2026
 20:40:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com> <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
In-Reply-To: <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 21:40:36 -0700
X-Gm-Features: Aa3M54ohj_RBtdOzTq9JILdfwE1DRJXmOxN39apmIoVh5je7kEZOKGoXLTmuIYQ
Message-ID: <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: iei3s378bnnsth3fw61g5js8uoatdw1s
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8F9EA14000C
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796186450-490806
X-HE-Meta: U2FsdGVkX19tyZOS7v2RtbkmCdltwsAjrqgOAv2CMZWzb58i8jaA6BJ5CZnXUxw898Vpy5ffkMucprckOnSQrl/zT2uQ92PCExHl7GGG3ap9WGCzzjbV7oueC2nbWZkruz4c+mw6nfZ7Er06yGLYu7mKz2GktCdb8E8FdEbWhPp+0WwV8SPykwffMO0oF7iK4WLbXfSPKc/h9EtbF/LQG/XwfyihE5/uT5TY8Ty8djeHeLXtHRMncvGmKJECzO/F3zEJxbHH6Ef5u3uu92tLQPnaGccRFhJNFVbCcuOBKM1/v5cnnZX+7aZ9SlXcslVBK4tMX0zPucrkHyHnp6NE+eTaWvS7oCYDd95nMW2BUYHJXQ93UC5yNHwnn543SkNy/0wuvJ1C+AybK3X35Vly5lhzXSewranuXzYg60KH88hnBUZXNyv5D8BUVC7tbMhlPjxcBACFUqICXBBQRhxFyF1dnFwyvqB0QYfRHjBiJC3CsIaspLLT/pL4d0H8TYR/y310Nbjb5SoKT0b9jaT3Q1PxY66vuDfdnj9imcggS/sZL6Hr487CdOWWcl5stByfTWiibAnQR+O1I6MG0B4ZxbFtLraJPnAznRLGPBZqfYmJ4h4pVayvwReKDoLk3prDs4pHvNASL0HiGo9NRC7/n0RIOSw0DUN2CBDw4LlZOFH0+GeCCGZnZsekBkQa/F5roaGHmjIFJaCVqndAAXkJ+RaQRd7Z1fm6RwQ4lsxjvBmxaK/FmNcrIogKfF7tuAUvpsW+lQllwtS+Fx5JzitBiOLeoZZgxTiA8LLG8C6ueTDY8enziM3k+y1IfTuwno7jHyoVGi5HOOY5452tRxxtpbvw7jzz8XoJjKfB8A+TMTm2R1WgNznoFl1y4GiGnMxJAax4yzbuaVoO3JsI/bTBK35164rvDZLEc/ZLFyUb2Jd6MM5sV1FdMv2jgD/SNAy3i9pMQGWvMUEqsaKnmBk
 uvC04iwh
 IMnm2/H7JdY7a+j6lhTDWExuOFT90sXsBHajT39IQmu8Snn/poZhHjPwt7W0jvFZi593nyotvn/4MGVaLbsoWqH4WiYTaiq/hJ2B2EQrGSz2K861mc1ao9BCdTf8kWqroLLECexYD0odGhpMKVANTjAdPjbqaYm2eK6XmQTqyh9yQ0WaAS9c12N0vvc33+XQv7ILQ8A/FwxF3otXNGfmYPfpbdfBBHGMtiqS+5T9OtGy1dnOA11OWgqN1DAN9ai2g9jteLyortwq7U+us8rtVGNs6TixteM8oZKniY6MNrifkIh5dArTnOh7YnhyPXXS/TdHjHqONbJBIDNojuTYKGN/8Yw38qXCAGCWrj4YepfIcYb6kIeHF4zqE9lEa3bT+KrpHp/vzqku4oPUwWUEB+7kUDmwI/ODz2vRl0AbcdwS0nYUZ3ducVJjdXOMyiOTNRsC8mk5jveXH3F+SbEy8WdbUfCZtrDU81vMk8le7la+YQ7cWGjs4dSN6SPRZmmxt+WJZPnA7hslOcmZxoQdxH0/zd0XF+OO8QVIUTlt5YQdX9G4PTdgWqVJkbFSv4/aYPlA6w9m70EjTDDxBFbBvL7ThGUXxpWCz9n5wzyp/fopgxbuKhMoWESJ+l9SOgVuFIPx+LIE7LGX95JT7vjSPSNtuABHzRn19jlTiz2ykKzV8FE8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:33=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> > >
> > > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr=
> wrote:
> > > >
> > > > When an anonymous folio is reclaimed, workingset_eviction() stores =
a
> > > > "shadow" (the eviction cookie) in the swap slot so that a later swa=
p-in
> > > > can be recognised as a refault and, if the refault distance is shor=
t
> > > > enough, the page can be re-activated. This is how anon workingset/r=
efault
> > > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > > workingset detection for anonymous LRU").
> > > >
> > > > zswap writeback breaks this in two independent ways:
> > > >
> > > >   - Over-count at writeback: the shrinker allocates a buffer folio =
in the
> > > >     swap cache, and the allocation path counts that folio as a refa=
ult.
> > > >
> > > >   - Lost eviction cookie at reclaim: adding the buffer to the swap =
cache
> > > >     overwrites the slot's shadow, so the original cookie is lost; w=
hen the
> > > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is=
 minted
> > > >     in its place.
> > > >
> > > > This series preserves the shadow within zswap itself, without any n=
ew
> > > > swap-table or swap-slot state. At writeback, instead of erasing the=
 freed
> > > > zswap entry, the captured shadow is parked in the zswap tree in its=
 place,
> > > > so it outlives the writeback buffer folio.
> > > >
> > > > Finally, the refault evaluation is moved out of the swap-cache allo=
cator
> > > > into the swap-in callers, so allocating the writeback buffer is no =
longer
> > > > miscounted as a refault.
> > >
> > > I admittedly did not look at the individual patches yet, but this
> > > seems to be too invasive. I also wonder how this would interact with
> > > incoming vswap and swap tiering work. Seems like it would become a
> > > generic problem whenever we need to move a page between swap tiers, w=
e
> > > have to allocate a folio in the swap cache, but we want to keep the
> > > shadow intact and avoid reactivation.
> >
> > Yep. We rely on swap cache as the synchronization point, so
> > unfortunately it will be a problem for all form of backend transfer
> > down the line.
> >
> > >
> > > Seems like both problems can be fixed if we can teach the swap cache
> > > about a folio being added for paths other than swapin? Patch 1 reads
> > > like it does this, but seems like we still need patch 3 to keep the
> > > shadow alive inside zswap on writeback. I think patch 1 only moved th=
e
> > > refault out of the swap cache but kept allocating a new shadow?
> > >
> > > I wonder if both problems can be tackled at once if we handle this
> > > within the swap cache, and if the implementation would be simpler.
> >
> > Porting this solution to vswap kind of gives you the generic solution
> > that you're interested in.
> >
> > In vswap world, we add a per-swap-cluster array for the backend. So
> > instead of moving the shadow to the zswap tree during writeback, we
> > will move the shadow to that array instead (and everything else in
> > this patch series stay the same). That is plenty generic - it will
> > work for all form of backend transfer mechanisms that rely on swap
> > cache as the synchronization point.
> >
> > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > might have to add a type field for that setup).
> >
> > So basically, this is another reason that you kind of need vswap for
> > efficient and sound backend transfer :)
>
> I agree that vswap provides a better place for this, but I honestly
> don't like shoving the shadow into the zswap entry in the meantime.
> Would this be cleaner / more generic if it's done within the
> swapcache? We can always move it to vswap later as needed.

What do you mean by "within the swap cache"? The swap table slot that
used to hold the shadow now carries the swap cache folio, so we can't
really store it there. I guess we can tinker with the folio's fields?
Not sure if that's cleaner though...

