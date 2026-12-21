Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57EE4606A685
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 03:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE3o7FWW
Received: by kanga.kvack.org (Postfix)
	id DC7536B05B0; Sun, 20 Dec 2026 22:55:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D78516B05B1; Sun, 20 Dec 2026 22:55:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C678B6B05B2; Sun, 20 Dec 2026 22:55:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9B6C66B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:55:02 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EF41E41396
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:55:01 +0000 (UTC)
X-FDA: 85566624402.03.82E9240
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0679E100011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:54:59 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PE3o7FWW;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797825300;
	b=NablJFCCThlP9qQtSTt6wwq+3Vcz2PNcjxNllZCFfpOTbxNOU/uyAq4OiWLCTHfyU9DjpH
	DXAPWzQkxc46wRbv1YqDeTkQ/H8d4qpvFi3iU+a1YAboPVzgi13BkFTb7Rx/JlChIMbSBl
	ZMgiASMMSb5TIdqXujeeLdIIeqJ78CI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797825300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qMOaYIFCQcfJUlpTLOuxKFnnJSgI3Vlcef70mRBzr74=;
	b=j9TTTGjtaqYzUFXxQbMyGdr0jIUcojW2OQYXWeAkGigElA4LljLEfwxuefkh1ClHqMzYkj
	21TIsCjZq+yHzVClmEOmQ53cYv1PDiv0EZWVfsHFBnkPrm2Dr+ysGbrkNTyMirZlpXmEev
	2jJ9aXXH0MW1+OTStK24QUDWakAQT+g=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PE3o7FWW;
	spf=pass (imf05.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 186B544634
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:54:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEDD31F000DA
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797825297;
	bh=qMOaYIFCQcfJUlpTLOuxKFnnJSgI3Vlcef70mRBzr74=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PE3o7FWWsnBGttCKAYX6xSIneUkuKn8iLCrepxhZxwyc/9U3wGwyC5Uo9zjiqrFEl
	 FM6PIpenfzm9HXq8rTjFIfA1dTvHPfDhIYlL/zzEub8WD4icWyUHpgHoxxk+WNPWlW
	 4IXwts7lnO0ad3EPkmRuk5VVrdWcukL4/K2FA9ohiJFEZdsXL2l/G0YGoRqpCbN8Oo
	 bB5xGELDan8NSo/AGMZjkOxRyPJah6/bj6/5S5gO8e54ET8db5tX++jQXvfCxyOdNG
	 vqs6bHHU9GVeXg2qZrunKb+ncPH0Vau3bCCMF5XDt2J/FxRVpmqMV98tM+gE5gR6/C
	 LxdqB8p5sNZzA==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-954564905e3so40358785a.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:54:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFbLCea2w17Plcz+P56ydZf/Sqc4Oh+6Go1gBxMD4Wrr22ag1aMsT0FjgzzAKxLBwDVep53DIP9jA==@kvack.org
X-Gm-Message-State: AB4q+uHX3zhsrD04EPfupRsYzb1mt93aCYBRPglrzGUQFhcv3imSZVFZ
	aEF9/WKnqAPPqt7jowpcLWCNNw3vtiJD/NTOKvCc9iJQEcvTn9y2Hr0VteK2bvlxsLktNnAdmo2
	IQbsUuxt+mH8JLfnS7bzM+g+sb0RO7Sc=
X-Received: by 2002:a05:620a:440a:b0:949:75de:b222 with SMTP id
 af79cd13be357-951dd4bd861mr1109739885a.26.1797825297227; Sun, 20 Dec 2026
 19:54:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221010121.157247-1-gshan@redhat.com> <sashiko-outbox-280807@kernel.org>
 <7870578f-dce5-4b9c-8716-a8c4f4fc5dd9@redhat.com> <afaa042a-6319-421f-9f1d-d15bfa6b22dc@redhat.com>
In-Reply-To: <afaa042a-6319-421f-9f1d-d15bfa6b22dc@redhat.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 21 Dec 2026 11:54:46 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zqU2BuYjcBy-+c=FPZobWfnaR=e3Oc_K-_-k17c45AXA@mail.gmail.com>
X-Gm-Features: Aa3M54o-JsO6iPao9fCGnPnGBZ6Km-dxgJiDhKQ01xy2PKwvr6Uohvt-G-4bjYc
Message-ID: <CAGsJ_4zqU2BuYjcBy-+c=FPZobWfnaR=e3Oc_K-_-k17c45AXA@mail.gmail.com>
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
To: Gavin Shan <gshan@redhat.com>
Cc: sashiko-reviews@lists.linux.dev, linux-mm@kvack.org, david@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
	akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	peterx@redhat.com, fdeutsch@redhat.com, shan.gavin@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: fzdibwuhy3p5kjfpoxuqxgkixoynqak7
X-Rspam-User:
X-Rspamd-Queue-Id: 0679E100011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797825299-775718
X-HE-Meta: U2FsdGVkX19TmbJYCwf6W8PYzeHqcOnUpK/lqdKs2OdeBxEZG8b9zieRR2WsrRlIdclpWWSA6Plo7+AxXJJs7vgjMEnEarfuCwRUSDyWORv5UMHNR5KZEPj0V3abH9l9czWeD471/3ZBXbp4FccPE2JupY24lkXAytPhvPSKxXvsPJWknDG1dUxsaoH5pfWYw0DzrrHQRnD7jY+AoqieElf/h0rzs7Kg+8+BEY2pZkloFiIKvPvQwnp3UUSc8KcFP4sMNFioQq6xpF+jLaTSNVJR+KKl5XUTGjlwDnldl3kuRpodEwxoG3PVHeZdpj64HO2XgTKoMm15livzSdDXvuqdSDzW36dL5MUENJYolqg2jmOl8F42ksB1Cyw7wFSsEKeoLFVBomyp95N/1BYvbXCGQDfKQa/MCPXVq2Ki/EUE7dJ3QR5dvJiVhR9EpAVWwjjOhzSh2sK76W6fPC6wL4/DXTKTLGHBwRk26HpfCmhrmsNRqAdJrpVYrewsns1MnZV9o2Bib4rqM65ebWn17kB+GrnScZLFkjIMm0WH54XPsTvPAwGEKuIwaNfK/Tk/KmKdO1OYcC8U0KNhsSccDbWzID26+hnjzPopL4nzA/Z56pN9m17h2HpPV0d6r4ulU7OEDD9w5FFx79ieoX14HQvDSKQfOh+L6yZp99hNBvtEsN4lWx+g7gt5Zov5DzxW3oc5JmgbLx/MJv2a030EGkWcG/8xcMNfVzRANleo6H5zqBSf0ftIP4WJQNmZsm2L9gCs9xBJ34FN7kKSoI/eoYXU7lCazZB37nPQLo/BHxu+PY87m55dMbhBWt/nBck2r5UnmedFzqFpoUKDLeBIBCE+C3hJDXLiJzKy67PYyfGktnKG0mruCXI40cwrdGXoTGZL2joFu6tEc8pf3XMNy/6HU99G5GQcKc+n8Q+ifRo5BEONDOhYAVQQB21qGmKswjs51hknIG9u4XD2V9T
 mTjeTyfi
 91iP4yzGetcoWL71NildYZ6BJSwksBJaoAxMmVF0wtRRwHqoVKwy0RsptiDqdz0LHYs77zt5y9TuHPHba4vSKGq3e8JDKmqxk+vG0wUOSN4n9o76VFTlRpv4oCv7iJPPASU91w/vcpcHV/xHQc+DLatqq1B89QUM833DUolPOmmeDp1JmymXHO5yMla/+VA5m01IRBKQBg3HrQNasxNtETU7K+yK2Ck0kPn/9SU1geo5QsjpADizpTgKew5p+wdlH9IKvPxNI1kbhRsdiPFi7zYHqTcWCNwUR+OVX2hHwfNMcJ+BuQ9X+lNxdKp5SM6pfj/AVWQ9bh6ADRlRCNeWIWjGf+KYkMfMnf1X4Dc7MZqd+KkES14DiKSRwYT69XymF5/fLEPSAglRCOS6fvF/lKzZ9qSIXMKaRP6MF+WAjr6hYIuqxyq3ZuSmTXA3dXUCDuhmyyky+nFbtl9z1jF7s1UqNF19vMKoOMLqNPeMTogvvdZVXz1Tq0P2GV6ropHv5r4BmKLX+2RT/AY7LrLd7Xq89UPnQf+BZuaavg/QNRaEUDJzBf1XliEDLebSr5ZW131H6I2eF3JDLn2OrWRMeVSCWdSBGGThhardzyO6AhFK5Op3k/0j32JVB6ypy90nVjpKE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 11:35=E2=80=AFAM Gavin Shan <gshan@redhat.com> wrot=
e:
[...]
>
> Ok, I overlooked your comments. As Baoquan raised the same concern in ano=
ther reply.
> I think you're correct that we need revert this back to the original code=
 prior to
> commit 6cbdd9726fb5, as below.
>
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -953,13 +953,8 @@ static bool lru_gen_set_refs(struct folio *folio, co=
nst vma_flags_t *vma_flags)
>                  return false;
>          }
>
> -       /* Promote on second access */
> -       if (folio_lru_refs(folio) > 1) {
> -               folio_set_workingset(folio);
> -               folio_set_lru_refs(folio, 0);
> -       } else {
> -               folio_mark_accessed(folio);
> -       }
> +       set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset)=
);
> +
>

Yep, we need to do that. I also did this using the new APIs [1]:

diff --git a/mm/vmscan.c b/mm/vmscan.c
index daa7e37c2236..e82ba737c028 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -952,13 +952,8 @@ static bool lru_gen_set_refs(struct folio *folio,
const vma_flags_t *vma_flags)
  return false;
  }

- /* Promote on second access */
- if (folio_lru_refs(folio) > 1) {
-        folio_set_workingset(folio);
-        folio_set_lru_refs(folio, 0);
- } else {
-        folio_mark_accessed(folio);
- }
+ folio_set_workingset(folio);
+ folio_set_lru_refs(folio, 0);
  return true;
 }
 #else

The fundamental difference is that you set the active flag in
folio_add_lru() if the folio is already marked as workingset. My
version was a bit silly in that it relied on the workingset flag
in lru_gen_folio_seq(). Otherwise, our approaches are essentially
the same.

[1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/

Thanks,
Barry

