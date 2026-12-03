Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1AB5606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 23:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fcTsigfb
Received: by kanga.kvack.org (Postfix)
	id C86AB6B00EF; Thu,  3 Dec 2026 18:14:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C37706B05B1; Thu,  3 Dec 2026 18:14:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B261B6B05B2; Thu,  3 Dec 2026 18:14:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 90C276B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 18:14:25 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2C84D401ED
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:14:25 +0000 (UTC)
X-FDA: 85504227690.27.498695B
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf17.hostedemail.com (Postfix) with ESMTP id 41ED64000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:14:23 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fcTsigfb;
	spf=pass (imf17.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796339663;
	b=Ncsp1GHw4Lc2THt57P5ZhZeVuLMtyOuc3HEDUwfT3KXwkq2mf0HG1bc8vj6Eo4QAxO1Tn7
	+lqfNQOvFKM4fmtdbCgK1pm0gCAund+T2KzscwSW7W0JS1HGtQrvmWYlRhSMnFFq+ryVxO
	AHsw0wmZiPxN9KOVwxF7NCKb5SCeJ+0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796339663;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
	b=rmc9lMRCK7P129dWkXyDV1m7MJ0md57tvATrwAn3n2kUcRMXOnEU9+48wEYysvXfL2fQXY
	DTKzGWCiOhSR9SRbWtMsWfOBaDJp4g2bX7NvwfbJE9j+ao6kmd3oMLpkbmRH/MBh6/AO5x
	F07Eg4tcaEjYQaGijlvc9QIJxwP0Iro=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fcTsigfb;
	spf=pass (imf17.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.128.44 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so2477165e9.3
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 15:14:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796339662; cv=none;
        d=google.com; s=arc-20260327;
        b=ew+JMBRalbAeo9BH3pTlt630NcMBAmk3pxNQnmhVOFhZZx+ZOeccjj+3n7HO723j34
         qFKbQPWkItJ+gZyvZoUqa2jc+bA7djSnFFW0GMf2j82ejRYM9u53yB1nub+MmpArcikr
         jE/Hkk6quwKMcgV8pbBpQm/DfzEk61kmPm0FFyCRXofEzK8pelGsBaTvkSf74B0p78Dg
         ysCZqcKVkJMkx1ZHXrQH37vwAKyx04bTcJql8aAUEr2HSru3L5OcBh3szvO1XjDVJBJD
         9kUBj0ZimfMVxzuYMrRhR8uLYCgr4x9yxHdvrqlWnIWELtDM4TNHCcPxRlIjSj2Nh9KQ
         7u5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        fh=EGrYx02GgxhQ8IEMKn5hr/zTEEm1GfkZtVeNcpjfYes=;
        b=J4B+EIsB4mbKtWJRqiNYhXbL8Exs0JVe6F1ImO0+RsWz68iMBh5GsIIRJgCo9SkLrn
         XBB1MRW9ClXQvI4jw+wy/fNC+RWS95Vv9oqwLRILMDJxgaVMIZ50J/5ljdHKW0pfHBFa
         G0AcABwB8NzExaXrcSrj117FLacjyOE8n8pdb3U4bvxhgRWZpRKq0xtGf6zJKXTpqfL3
         jUACYayAazXTi4ikfmMIi27NapHnBj0UW/xGpGOMSIxAJaYYYXCjnxFfeTOVoJFTj4uL
         uv9vFT5kenu+yzx4+fqzpMKJW+CCDQ4RcwAZ7Esjqcc+O6DdTty2bqvWxKlet6MopA5Q
         4v1A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339662; x=1796944462; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=fcTsigfbD68wKx8iCU7oYtSwBkXeQof9gy+P8PFwq1HnyCzGuhfU975XKxkjPFTtC6
         Q/9RCJl3jQC6XGbADxzvaSYugA8/VFvjn70Qh7esr5TysgYE/mtD5VDCcWY25R0uJ3qV
         xJEun1CBBON7DtuPeglU5E7HGB9xPesVxzYAa+kYoywcZMOzjnI8lFlmBYCLgIe8hAN4
         fBdKfPI79Cr6GPuDAky6IEB/9uowpCVXzmr0BZlndMJURXNVlCWoCH289uel+N2QUqPA
         HDOg2zMEDwOGoZ0cLxMZWZ3+hD4MUz4jXty5CoK09ZQodOwDY7SCCnkheISUvs0W0n+v
         gD8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339662; x=1796944462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xuNUfmRwxmHzd5N06dH0qsR4btYcRtOL+M/JSQ0ArD4=;
        b=ADRA1jq+mT9RkoNrsnYA5026KXKDd8jQ9HrX2INF3iPwSezPKBZacqzcJ7CGHyZ3Jv
         hMiJmi4Y6SQ6dQERchCPnRzYqPcdSoFsdAe8yhdeCg0zMyCc2xvPzQBsFZHf/swcK3az
         0BV85EXhXbn1FNX/LYmA+IQ0+wv3oIir2qECPAUzMUCc+sldJtyFnx6SUxoBrxZauJFO
         mc7JnJSbyj3FWCwEHycIRxh7gCy+e4hr3jtylFvvdjjlM8Dp+YwXt+hBjKmTwdFxlumU
         8fy3NqVUCJx8VvYZFs+arlfalKGs6VgPmhRoduIfIAdkJ2Z/yj2W7IgOS79lHFby09CZ
         AxHg==
X-Gm-Message-State: APuU4Z96xyD6mFBbmQJBkPOCzDIn3Jakaj10itpIL2RuSNhzzhmKcoo+
	X0iuscxdQ3gVqOpxUVqdGTHSBkvjZPTbxgutJXRySrj66NSEkPXsjTAGI0OM6PEcDg8NP66ielO
	9PbOWeMK8ALx2ZK+1zYr3Vfgnw4TeAYI=
X-Gm-Gg: AZFdTZfNVnUTws4T4s4xF/xJDDm/oyDueLM/8yQsbQjdThygNV4iPfl1JTKoK4jYiMn
	KNH7I3D1Cm2IrueaYntw9/4Fvm6K5+/6O1AckgR8dVWnNnVyXFEbIKLRzHl7uMyb9fspOEE8sg2
	DffAFRGA+H8bkhgutc3OVxh+c72Reuw9rNKt6MAMPS4hjecMORFby+I0puxHt3pLg/gaMqF65ED
	a9Iz51ZdBY0MX7EC+YGbGBrztjLmWghpzX3/tzg96wjsst36KmJu/Rfy3AmtNyuagoghedowsqR
	mP19NFQfMIPN/8v7ciLAgwCx9mb+mw2UnQLfn+izJ1AUUZ/d64gH0m7Yvyq3oDQQAPnD1kIdV+P
	KW7OKo1TXIJ78dF6FONpUQ5e1AKmKVMzIFE3uMLhexmWmzO3h9fJvBxSeIsmOa2Ge7mOBZmqv2M
	A1SDNahaiQYlVE7UWx6Pj1I9umMdB9fyvTTwiE55Kb49sT9+gqJWYknSyKDRu6fPp3u7K8p3BAE
	Q==
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id
 5b1f17b1804b1-4bbeb879e24mr2897985e9.13.1796339661800; Thu, 03 Dec 2026
 15:14:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com> <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
 <CAKEwX=MtY-ivj4xGiajVV1ePy4XH_kJ93kFQirehUHqmcveD8Q@mail.gmail.com> <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
In-Reply-To: <CAO9r8zMPfr1M69LjrUiC_s0VL2qEVRck_jicGM5iE9Ws3seLXA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 3 Dec 2026 16:14:08 -0700
X-Gm-Features: Aa3M54pwlo55isSsEnNsikiEsnNgQE1gmbUbf_2F6xltIF6sNu2kg4SnnjElpQA
Message-ID: <CAKEwX=P6CY9W0dRqRDc-o-jy3SHPztSL-aMjiQWkVAccY_+hgA@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Yosry Ahmed <yosry@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 41ED64000F
X-Stat-Signature: xdj6qp19szwgcsyzqf3on139qcq6pg7r
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796339663-373839
X-HE-Meta: U2FsdGVkX18MrK6QWF+YFRyi3QzzLwnQ2x3VSjpEPQ/QWiKfGTwUm13TzDIN+4jimlwbbDlYYzT92o8Qci+Bc8qh74WQbeSAnGZndVTTpDuJLYvjJYUsYAqrMvFnG6/k5sWqd8WZBIdyVnpEforXhg6xhiszWxQlHIijqW24wtc2/VZs/bIAmFYbr78XMZ+6/evPDQmFLQhc/LsCzvt84ATOqD3EucMRV7JMYdlU6MIp3fxghYPiYpAAFmGhhWEklz9F+mWw4gP2Bb1UIDqQp9zgAVpFu3RV1Cs55YNAVv21hBdDb9EISr9S88kkGisFU8ShSivEtCL/tZbnbWR5/qqGBpo6T9DCNfz7DsrswTF4CUcoYo+caPM2FJflmIONxdLqQU/5wcKbFF7iTiUbcD5+WCGzw9YLd01cUdmPrJuYEYVGperQ8CrZeD2bO4memc5iqErvASbPZvISXUlwJUU+JFXp66cefVloUgjzdh7dqGOxVW5tDHiM2xOsKGqRIJ0QjkiQmA45pENjeGyoNCF2DDmrHYCAcj4DzV3WmsUGiGTSD8Yx4nz3+P9ezufE+D5pI8oZ8I6uwDugUqA4rAWfGaGIXLndwumwhdt9pgsPlwTNAIjJ/lUqWa+bum7vsIRgnZA3ow934AfuNQOjHUdBdeWHiyunBhsmsuLv3R0rMVE2XnnAxtBwICcFVHsmLjsmBtvEjZhA8dK01QwoEX0ZX1YG+nJjnrNwwhU0JdHCRK+H45MkyBQ3U741Mz27x9C9bkUA4uqZFfyPt3GhVkIO18e/9NhlrDdLwwYSTMOdsb/zJqwwl8O0srE0AwaQc9e0hytTeyD8OQi6UaWhSq3O/eK/X8dHd+cxEBJB7DlBrZFC7hFnagDHRQQv4W7yDwrwnj+oDT8azRPy/+4AS9U1+FAAaM4hDSNywsCZXpGJbRzGNIcBDf2LTbmO2UHL4/ncPlqKC2pQs8jLgKb
 j/QlonpV
 /l0hp+hR61YKbZWICBXuGRWP05t2T0dUX58fkk8neCmBY/UYjjexEOEk9fQsPRcdt/YqXPChVKMce7sG6oQbFNOMYvDHc7i4XXw2zINYvv+zBTw1Dq59e8LGrzLujBgo1Vs0fajZm3LpVYWndgKX7xsgO8LHZIAvLlN9kH8yovVVvNFArNXRcv2TfApe1Xd85xLXZNw+k6mUqvj5DXfv/0Xlu8m+OMzQVQeOHVDOV6Bfow0itpcSwlZymFgnqUAoE3nROoKWiWJCYkKXAJMs1/e79HOL89AL55pxmwkSHB1Fyw5UDWTutLvDUJiac8tO2zGKHfaaOTK4JfxJEzJQa7zPIHYr9M4OdIODLU9/qicoz6fRns0HGMHDazSZICADwfODy0dIFX3MPhzDm52j8bgc8msnlFecu9MGzk6L3tPmnB2C2KHh+2U4uyp5KN+NwEI81eUAgmqA01iQHwY648FUtMUzRMOtv6j/aefioHmDcxAcDCOtx016xIld3VKwQKIYyQ3EJiacFISrwkcHqNsuTQ+/nOVE9DHudkvucLvqYqLq5knsIyfogBkD8vsD8rRyRgTmuWVKyH3yiXd9r2mtkvo0rRBDWn9U+QbV+P7tn88mS4qRqjERUnPu3XSYYSSgoQR2aqdvCxYs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> > > > II. Design
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > Patches 1-15 build the optional vswap implementation, roughly equiv=
alent
> > > > to v6 in functionality. Patches 16-20 then make it the common layer=
 for
> > > > ordinary swapping.
> > >
> > > I assume that if we decide to go this route we will fold these patche=
s
> > > into the series (i.e. start with always-on vswap to begin with)?
> >
> >
> > Let me try that one first. If it's easier to review then I certainly
> > can give it a shot.
>
> I would expect/hope so. Thanks!
>
> > > > III. Mandatory vswap
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > > In the v6 version, vswap keeps separate virtual and direct physical=
 swap
> > > > paths.
> > > >
> > > > At the last vswap sync, we discussed making vswap mandatory to simp=
lify
> > > > the implementation. Patches 16-20 apply this conversion after the
> > > > optional vswap implementation.
> > > > Anonymous and shmem swapping use virtual entries throughout, with s=
wap
> > > > counts, swapcache and cgroup ownership held at the virtual slot.
> > > >
> > > > Physical swap supplies disk backing and raw hibernation slots. Its =
swap
> > > > table records reverse mappings to virtual slots, so backing reclaim=
 can
> > > > find the owner directly. Compressed zswap entries live in the vtabl=
e,
> > > > removing per-device zswap trees. Initialize vswap automatically whe=
n
> > > > CONFIG_SWAP is enabled, and move virtual-only fields out of physica=
l
> > > > clusters.
> > >
> > > This section should call out the extra memory overhead when zswap is
> > > not used. More generally, I think the cover letter should call out th=
e
> > > memory overhead for zswap and non-zswap cases (I believe the former i=
s
> > > 0?).
> >
> > Yeah the former is 0.
> >
> > For non-zswap backend, it's 16 bytes per entry! For the forward and
> > reverse map. We can get rid of the reverse map, if we can get rid of
> > cluster readahead, and implement a different scheme to do
> > swap-cache-only freeing. We can do it as a follow-up.
>
> This is per used swapped out entry, not for the entire swapfile size, rig=
ht?

Yup. Per-used entry only. The reverse map uses swap table
infrastructure, which is dynamically allocated (i.e on demand).

