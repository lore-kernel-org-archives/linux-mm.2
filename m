Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D79E6606A33A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xs3LGa+y
Received: by kanga.kvack.org (Postfix)
	id F2DB16B079D; Thu, 10 Dec 2026 06:41:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F05856B079F; Thu, 10 Dec 2026 06:41:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1A6C6B07A0; Thu, 10 Dec 2026 06:41:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B7FD96B079D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:41:17 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5B1CDA818E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:41:17 +0000 (UTC)
X-FDA: 85527882594.25.032DF0E
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	by imf11.hostedemail.com (Postfix) with ESMTP id 755574000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Xs3LGa+y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796902875;
	b=pofTl47iw3i0I+DOQHe3F9D5hl601CanY8gH5YBCQBtZ6B8SQfPLdHkEqeIc8vaIAixRjk
	eeUL4j/zlIyZMTDwAH5pM1ibtKKab8UEQks+eOipY7d7YFaI50ay22KDO/2t7Rwx7OYE5s
	C6Ru6kbG3nkioLBiwmef4cIuqq59gpY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902875;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8XOHfl88AxF2GbBpdJM5e1ckar86ONixRpCbbO7DULw=;
	b=jBTr1LT0eAwcT68dyH/7fLlvDgwHUN5kicRLoKDRMtP/8x5dIuYpfZ6v/Qk3mXRqrqFxjT
	udx4LZR/Zwrknq/4QoycoVYrueY626fSrH2tGa5fAPIBYWP6g/6QZbbfY3McUFMTdQdmWB
	Yuii75kdEZVKNu7NnqWqqvPzDPIsFoY=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Xs3LGa+y;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of studyjinhuang@gmail.com designates 209.85.214.176 as permitted sender) smtp.mailfrom=studyjinhuang@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1d18fbb98so15414085ad.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:41:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796902874; cv=none;
        d=google.com; s=arc-20260327;
        b=gz6jcoJpaYn+eKDsPK8plFo1aeD/TiQURIvS1JK6x/z0L7IGYZ41R7gfsN1667jCLT
         LST8Lk9rwzbAYczQI1sO2AQWyZJUPlMWrgfGxjrxdW8s4+bX4KhCIiOnGFoEuj6OFEVp
         jPvPAScmkvE+qryhjrIrpRyGZUxYmaFciLPKgCLAB0WXhnlIfZUx2P4dZ8dptIFhfvzx
         43Raua/+/D/0pOIUueNgj+/pRpwP0OwIsHohLzKxlT9057KMT6hsSVIi9Zvg2jpX6VWj
         DFLrPzk//gmE3u2q/FTARZWvmmio87nMogTbEVx1ofVHU12UIIs4aYqh+15uBgoqtqKN
         6V0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8XOHfl88AxF2GbBpdJM5e1ckar86ONixRpCbbO7DULw=;
        fh=iACyUlfitxKKu7XDRprCRuTPHSeGRtsLNson8WmgpQ8=;
        b=mbVc3u7rhE3BMBgb3fGo1jE0w3jI8NPLIv4fS0j60pde4CRxZJwk+2X+a7KUC/Puni
         5JoKMxK1vp2/9eQv7JF9mvwioYU4sWf+j5ye5sttC3DsmF+HOR8lX+N2plc0WV1KFYQI
         77YASdnmb3H6/RvbC1SjlSk9/IbuEUD34c++TaeTUVNBCv53jhCIuqN3ZvivPYNHVtwG
         vUd2HYCvWC6XxmsmaHg0KyJno+4gzsfkAV3UieYvdRP2Im1iX3yaZjo3nqNPdyitcb90
         bkaBJu6KYaKqQokiHL6B+NeNbHka01WylgatKVT/ijhw1fTnraxYTlxBN6MXNgtt6w30
         QcPQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902874; x=1797507674; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XOHfl88AxF2GbBpdJM5e1ckar86ONixRpCbbO7DULw=;
        b=Xs3LGa+yBzrqOUJOmdwSpgE3zhkEQ3ezdri9EIZJ2S/hmQ0UaWVUEnqAF345ALWH+L
         F644+7Ldi5Dwd3PX7Ik5FkqPou5o5v5P5VfNvgj0muqoDtS2O8sPeu2mspeFAWptWhIX
         VzFOfdhe4PRQmUQXSKPqdklN6Ous+DRgYVrn7TerZPWugDASGDpVGI4uX7R4pgA5dvAl
         oWgPSnUcW9x6SWVM506XeB2WMleLOQvsP95CdpKymnJ5z8ymTnPFQLT8jJDCGPvr6Ocs
         gzjgJgScOkuXwBQ4ivnGD2bVnMgJO6fMTAsrFhydhBbtghZoDT1mVLo2pJQ1tFp+5swK
         i/tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902874; x=1797507674;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8XOHfl88AxF2GbBpdJM5e1ckar86ONixRpCbbO7DULw=;
        b=tjvI3LrG4qU63suYnQ3s9l54ucchswj9tA1N0wJhjQGZf+aiENpegIiUYZ0on+Y5/w
         4TgLfEqLEgYhQ57sKFrev4a3FHBLhaIlMbVUxur9zmhbdjbxq6iEHwP4pkbkPw9NJjRY
         Iya+QjAEqqMehrOqPJVNIOmdvHn6TaWsQ/gkt1S+t4VveoXhlFohw7nNKnWpNfC/vEKm
         AGkLp4whpc+tcNp6h2BWx+aGuLc11kiYPw3yzD3XZB4Vv7AvBvM87TmCyxY2z6wQfheT
         BMxSLkCYDEY+WZYVQaLFQRuTOqNIgId+UBKDY9vpZAsKYSCMPd8+Sb1KQRAPkflPAQ2o
         X3sQ==
X-Forwarded-Encrypted: i=1; AL+hErEfM1FGUaIxCTqqdcip7oVpkL2WDCZa/7UXrMFjKu8/YVmINYvncCQZ/8LsbRIk6oiNTT2D8f6pbg==@kvack.org
X-Gm-Message-State: AB4q+uGsIWjQOu7aVQ9NEe77RsNbS7g+C/ea/0waSRrJCxn1ZvHsGTkX
	XE5RyhQraKNoiA7NSTDACMkARKNQcEUsNbVBrM+e9tzwe92h3SwlmMcfca+WR8abJq+GJzZKZ5K
	6ruPfrbVBL7/siLpGV9IAag0C22QwAfw=
X-Gm-Gg: AZFdTZdV7NCAOX8Fw7yH8YYNFLuDu467S+NaR6Rpvv6GviHaVqFPmSPOzbT5ko/+tJ7
	8wOgG1n7lQF+qyOWf5vUksIqLGDKbJIe8Kxj32x+OwJoDbPa6+CZc0UgObJ6eI6pTfvi6IC1taY
	jkaXhjRQKrbK55xl+Vxt6Fx1mOJylXopBfQj0nKOXEOFCvK0BhWyExB5I2UWDOKnDvGXVftPu/0
	r5ZH1YI5aj6YN7mx7Eu+xb5/4MljywJwx11vAVlfLw1Py9p6rMiS01K4WYqb+qDp1nIFCRkn53e
	/+blsHnLR+Y/OSwFuga4uH3tOdwHHsYABSf0RG8xKJ5BkZe76Ldq6PYYxbeleGPBYYz5hvp49Vj
	7flPbnzdGbCKqXB8Bl7hAw3AYx8S+P4ztSg==
X-Received: by 2002:a17:902:d54a:b0:2ed:352d:c619 with SMTP id
 d9443c01a7336-2f42c42cb8fmr54369785ad.46.1796902874221; Thu, 10 Dec 2026
 03:41:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210111950.852198-1-studyjinhuang@gmail.com> <744a9f75-bbe9-4daf-92a6-354e910f9ea4@kernel.org>
In-Reply-To: <744a9f75-bbe9-4daf-92a6-354e910f9ea4@kernel.org>
From: Jin Huang <studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 04:41:02 -0700
X-Gm-Features: Aa3M54okRdFMsI2mnQ-gh6gz4ZRnHGIoEziqXbvdKbIH7J53TIjxi17-GI_K0sU
Message-ID: <CABj7RUpYB=3Yuisof7WNkoch3ETg3YY+L=5-LtJBsCMWknpsUA@mail.gmail.com>
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@kernel.org>, Hongbo Li <lihongbo22@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000008390b60662460d57"
X-Stat-Signature: eq77z765m8sphe8tu5dhhkpsat3zjry9
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 755574000C
X-HE-Tag: 1796902875-363917
X-HE-Meta: U2FsdGVkX18YqSs5v2oJiTYYN2LEVfFw5TDF1MZtyfQ30esG8n1PY6HIlbetbM8pPJ8b3LHcmAWLNsdwQTCwHJAfmGde6FTS8TUeLr9DcgpxcRsQp0i34EYwafv2BAo41PqU+3niJGIrbEDxNRZcfYo753TVPQ/hsKDKQ2Z4P8WnaAgGAEjyzZ5SnMxnI8BwEwa524jAKICFZ/kGMyqYxOhRLlkgNihcS7u6qhd+J7hwDPv8EX9Mhw2JFvx4E22KgJZa3XWqDcc2Q2XWgDn04ySvN9EnD/0dl6v7O4zdVf0fSI8xdDEVYNZ6s+tQz6iOKKR5M3blJNCTrhYDnRxJW5sRzSdeYWJeasDnCzPgqQep27DMxRtet8mo3iMk+iyBkLYKKiRJNyJdBaHAnTJ7ryOHaPNfTMgszQGrfxzhAHumU6T3fqzMU3EPsovm9tIi4neUD57d3nhEsiNwvi4cgzzvM5nNSH5gWVGMbk+DjrKLG/M0midjcK77UAhP1F06iAVO/4+O7Jnn88WMjfBjWxyosybuabRgZmJ5xmqf8a+TXVAUu2gUCt6diLBTMEB0Y8w75I0gVOv2sw6mjzZ2mMqd6yNC55hAXhLK4eGDpmjitpRD9mQ59Td+/hH7F1IaXBu3eSqUmmk4DInbBYpUts7MbQgTlRTaLZ+3aoS5r9ubz4mO+yusLMgv/wkj66QMmrxoTWHUmVOnbAC5YhwZHDVXHxzv+uIrVV1IcVAipgGUrgir4vrN/Z3Tr19RY9PY6h+uVkJSrJs9Ks6BFb2AferXioptfIhovDJLhnwf7An1ZJZd+i7FTmoUxbJNKF9E1qgZYGCrvfUE3Wy4WbEwD5pA2Zh+LAGXAn63tJ/lIsIH4cfPPJv+q4naXeXbxAnq5Dvl7YjLV80LYfeNlkS715+isdlgaEdaMoScU8M/IEXOjp9F7S0vfyZVW77eYU5ZKtN8UPaiqVNbd20jXxB
 GVC6IvdC
 DSwevmWi7XtXD7/lNA3TasH+8qsxwIH84SJoJet3uC5K6dCQFfv4R5JLLtbVom2Hi28QwNWz4olounuEsTfqQPQ6ACkjO1cPN1PfSrYb2/2NtIhvz4i5hIA9KQj9hYhhBP5SAMXOw0F/6chymk3GHXNqNKYEHRFbWZrTtpQZKelJdS9el9HzDHwfq3dCqIGtbV9oNrx+IgMSkeScEN+IUrQKbM6aDIKFb9/k+btR3L3085Z92vRE1hEmTqM/4cEeb4kRXfzBAtMNG3kBZedgcSEe/cU8M9liz71Tg6aKlsaRzE1fCiVRoNHSSkQdTil2SEKn6R/ksa3bffl56kNDg9O0xdZySka9h38v11VtuaRdsnByBh2n28v2Ada3hh7kV++Zn4u6b53EKz7jeh4o9YEA6At7W97fe1QlfTCytwGz5zLQp2HDlIFZfU0GfUY7/a3LGq4W11gMdFIc5dzzRBjdiZtJ9QhyMymnSCFVTVd91DPluknCou7Sh5m4cxMP7Nv+6kJipsVOIh7tm8mWhi+E1RyN11jQ3l94EVgX8UfexF2VmJdvLRz4wkRn0b3JAM10G2yRtacUGkvN/hTOfTwjVM+0wJgIt4Xz7vbz3Hbnqokj7PVRvhtyIr9G8Uku4IXEtimyqKZeSvT8tVGQq6fEJ4T6gnc0EzTp+lYqATnJqVcZXZ4qoTpgEk8uTPvVlk7xqtu8W16ngJt/eO3QEM9JqrVGllbDAJwHYwMbwmtycL6b6KTB8UU7AplOlnwe9vsbOAyWv6SSbFZJpD+6RnuyKZbi0nZdajORz/pUc/TbWyuOdKOOeEg8UIdGCHQwZcF6J
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008390b60662460d57
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

It isn't, sorry, my mistake.

Andrew, could you please drop the Cc: stable line when applying? I can
resend without it if you prefer.


On Thu, Dec 10, 2026 at 4:31=E2=80=AFAM David Hildenbrand (Arm) <david@kern=
el.org>
wrote:

> On 12/10/26 12:19, Jin Huang wrote:
> > If security_inode_alloc() fails in inode_init_always(), e.g. because
> > the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> > straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> > the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> > has set i_mode yet: hugetlbfs_get_inode() sets it only after
> > new_inode() returns, and inode_init_always() does not reset it.  The
> > event thus reports the mode of the hugetlbfs inode that last used the
> > slab object, next to ino 0:
> >
> >   hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 .=
..
> >
> > Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
> >
> > Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs
> functions.")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes:
> https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
> > Cc: stable@vger.kernel.org
>
> Why is this stable material?
>
> --
> Cheers,
>
> David
>


--=20
Thank You
Best
Jin Huang

--0000000000008390b60662460d57
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><br></div>It isn&#39;t, sorry, my mistake.<div><br></=
div><div>Andrew, could you please drop the Cc: stable line when applying? I=
 can resend without it if you prefer.</div><div><br></div></div><br><div cl=
ass=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_a=
ttr">On Thu, Dec 10, 2026 at 4:31=E2=80=AFAM David Hildenbrand (Arm) &lt;<a=
 href=3D"mailto:david@kernel.org">david@kernel.org</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">On 12/10/26 12:19, Jin Hu=
ang wrote:<br>
&gt; If security_inode_alloc() fails in inode_init_always(), e.g. because<b=
r>
&gt; the LSM inode blob cannot be allocated, alloc_inode() passes the inode=
<br>
&gt; straight to -&gt;destroy_inode().=C2=A0 hugetlbfs_destroy_inode() then=
 emits<br>
&gt; the hugetlbfs_destroy_inode event, which records i_mode, but nothing<b=
r>
&gt; has set i_mode yet: hugetlbfs_get_inode() sets it only after<br>
&gt; new_inode() returns, and inode_init_always() does not reset it.=C2=A0 =
The<br>
&gt; event thus reports the mode of the hugetlbfs inode that last used the<=
br>
&gt; slab object, next to ino 0:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size =
0 nlink 1 ...<br>
&gt; <br>
&gt; Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.<br>
&gt; <br>
&gt; Fixes: 014ad7c42a69 (&quot;hugetlbfs: use tracepoints in hugetlbfs fun=
ctions.&quot;)<br>
&gt; Reported-by: Sashiko &lt;<a href=3D"mailto:sashiko-bot@kernel.org" tar=
get=3D"_blank">sashiko-bot@kernel.org</a>&gt;<br>
&gt; Closes: <a href=3D"https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-=
8c0f-aa346aae02fc" rel=3D"noreferrer" target=3D"_blank">https://sashiko.dev=
/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc</a><br>
&gt; Cc: <a href=3D"mailto:stable@vger.kernel.org" target=3D"_blank">stable=
@vger.kernel.org</a><br>
<br>
Why is this stable material?<br>
<br>
-- <br>
Cheers,<br>
<br>
David<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature"><div dir=3D"ltr">Thank You<div>Best</div><div>Jin Huang</div></di=
v></div>

--0000000000008390b60662460d57--

