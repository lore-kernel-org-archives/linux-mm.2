Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3245606A681
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 20:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqgXCUs6
Received: by kanga.kvack.org (Postfix)
	id 57A096B05B2; Thu,  3 Dec 2026 15:37:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5519C6B05B5; Thu,  3 Dec 2026 15:37:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 48E656B05B6; Thu,  3 Dec 2026 15:37:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 20C896B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:37:21 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9D7A8A0002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:37:20 +0000 (UTC)
X-FDA: 85503831840.30.E569EF7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id BF37740008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:37:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqgXCUs6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796330238;
	b=534C2asXn+etWYKYx7AlUfnyFadvrC2SESfqhXNDTdLMZ67N0SzsOKL9nR+xu404oVSzi5
	v1KARRgA8UpOJd6yqKqTalN/IqE6+5o8ifG44e1BW8XTbQUc8UsnwEyAXYmVDBUe9xavlN
	7IUlbw/VvkQnPkLO08IjXQYJLrQQxVA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796330238;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4P9KGuy7e2fOTpl1sS3vXM7Y+ivPadjiOVmMMjDkAqg=;
	b=OTp2IY+ypcPFzUlvm9CI3xWeXWqo1RcvdiKgWsDgTC1KtpUkPcgo00fgWa1lw9u2jsX+Ki
	0hhQjeDu5dKMSnETt0AzmJQ0Xj7jRdz9v5vi1SzNb3ATyoLcdpDC26u8n5DfIQkFZWE0+R
	Wz9fXDhWeagX4QNEYWMNEV75leAX4uc=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fqgXCUs6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A33A240DD9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:37:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868751F0092B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796330237;
	bh=4P9KGuy7e2fOTpl1sS3vXM7Y+ivPadjiOVmMMjDkAqg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fqgXCUs6gKYRejg/0umNbvnstnpLH07qM0PYqTW1liviJrca/96XKcesz3vR32Tiv
	 Tx5WCfa5NQyQhPUr/PWC1N/0ghzhv53LqPUUBIa0YbyVBA/Ei6F+Y2FwDNLDQPF/pH
	 aygdCoXgMevxO5cAlG94Yvmg4GAqVreCtC7BHfDCsOrvk7YO6nIFYpLDL4XQRbJKnF
	 0iXUu9g6FLQt1N1FBavNGEK5x0wtdmzYBvDMDOpDFOFROzGEf6qZc+8bNZXLPZ4ORE
	 qgdflM0d7MYR36HW+ee3Gy+w/0oKyaKkwK2DkVk9ITxh34ExUKfiA5NJd4mE/SqmVO
	 /iPFEHwhbynHA==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94960131b30so17010685a.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 12:37:17 -0800 (PST)
X-Gm-Message-State: APuU4Z8DPL2ePGGnTlDO0PWxrVvNBaus8A9llkAao6JfxNVDRFGSZ3dX
	IhqJ68H/YfVwuTcSjLWudiC+9wd74TJjwxwt4yWkrqw2ppdRx8TtM9HSTdteRE5V88OjO1cTpyW
	zpcpUV0yiafTy2kjed57vYjEL+Cm3Qfw=
X-Received: by 2002:a05:620a:1301:b0:949:3c50:12e with SMTP id
 af79cd13be357-949ba80e816mr8172763485a.12.1796330236972; Thu, 03 Dec 2026
 12:37:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202061720.284064-1-baoquan.he@linux.dev> <20261202062040.284330-1-baoquan.he@linux.dev>
 <CAGsJ_4yLoRA8LFfiA+rtH7TSMUSNcE6cz9t7ZayPcWUitmU6Fg@mail.gmail.com> <axEmxxavftIJfmyw@fedora>
In-Reply-To: <axEmxxavftIJfmyw@fedora>
From: Barry Song <baohua@kernel.org>
Date: Fri, 4 Dec 2026 04:37:05 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ycfFgwMPpKA+YrRrbddR4SRqPZByp_sYpubhf_Jb5apQ@mail.gmail.com>
X-Gm-Features: Aa3M54pmbatLXZ73j-thIdj3xASqpN3RfQO9XMOGCUkLY_MTys-Yjc_cxTgeVNw
Message-ID: <CAGsJ_4ycfFgwMPpKA+YrRrbddR4SRqPZByp_sYpubhf_Jb5apQ@mail.gmail.com>
Subject: Re: [PATCH 4/4] mm/mglru: stop counting isolation races as
 PGSCAN_SKIP in scan_folios()
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, kasong@tencent.com, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, baolin.wang@linux.alibaba.com, 
	hannes@cmpxchg.org, mhocko@kernel.org, Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: BF37740008
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: 534a6joa1k8ip11qtgz53pos5ixzh75j
X-Rspamd-Server: rspam07
X-Rspam-User:
X-HE-Tag: 1796330238-55744
X-HE-Meta: U2FsdGVkX1/PjpNPz6MVWYkKTrYEtAkt4Nnc0P9SBgGXIaeNR9+govDPHOhGP5UqCTeFU96Vx3YsunWMWI8JOlhmsu/Mk18W9hqfj3mzL/5uPGJRnAfxp+v3ra0Zdwr2aogA/SlDOOVFQGgVMCOX6AbhJVyBkaChLFN7zwvEY9OIxkYZ9tgDMyTFI0AFB8U2sO2atk+9MWpnkc1y5XgAF/aHlLDjxdQnBLNzbvOH27POF02vfGrSNr/7FBYA+GrxAYi6EXfsGLI4R8KQax7rbwFTa2gQpTyMc9hxSF/u8lVNpVxpibK9tekfINYJimyNMWBFEuOrVTu1tR5+fIBS73ZryZjm5BntdT0qpOrLd0gBSfW0s60S4+thvNd0/02wXMMp67cPfFwdQihSYrGu4HjkkSsEE5FvNu8D8DgNvBAu1C+dVspOJJ5Z+pmf/JGHEzt/Ip0pQh/6ek6dAQE4C8wX22nI/KXKGMet6cg/ALXYg3QeP/eH94Zg0LAJcOk6H5U6cqdxZx6rthPyHoo9DsAZrtkWwEAh7xlLZtmy6EKOBLPBm+8ILgWefg4AqK2q5Wlqg/UrlfoPUeRYDxiYnBFrHvAWejEIMgRMmrLuQpBy6SBxJuOtTseOGC6avE9so5v7Wt5uVWO6rTL5n8NJjDPvatn97FIHcTljiRwKdQEMPfhRfhEP3XSbzsxdEk7p+ewQOkhJxwKeuNKH2qun0ApGrGlDgZB3v2RQb8UZwupNJHL4TZuPjM5rE6sE1/qQvH+7EPdO9cdX6FvldkBaENVAE6A161vO6lyutvEaszD98MEEwntIlztfHwhONEjIQRHtp0LlcP/V05O2zj54Q75773taFg+gBpnf4SWXAW/9HdfzhV7FpTMV4582oFtyqznTToWvXFpqHp04BHRR7ZFe8CRtg6l+gMnunY0psNT1NXztbLcvPrYpMR9sKgBdrohKj0gf2Z31h92eEaO
 CjeBz/qh
 fkKwA6QP1V6PXRPyYa8Zz2YLnnRPqSBmF/kI3XJ27PkcffeQN2OJNMFi82je/hi+FR2v+ImWnA6Ix3O9dxexNgEdbRpKs4xTLvE1mOj/dLsfSOJV9Med2bDSug798X/G42p5FAAVfDDAzOxqYHy5Cm7lCp6pq+D3//6FocBk7ckardXHTjVohYXlSx3EIPH3rJ5Phf0thzInKDoekUwxVzZeT+UYfAb2F9julTomJ9uyxEtdj+v5Dp03zZODpu0Q4nSGA+sAVeBRpdAiyW8+Nct5ieW+WK4MKtPx/2cNVgK+eUejD54Y9nvEwExjTOQR2t8aEYoy2zRoPE5uHJXP8QOPd2dLdc6q9Iv1X8Lubg1j2koIsvJ7SraQ1qaQpB9Nix821YbHVAdgzEwctwWjZS1k9IuKOV1Vy2lX+A/qduCByODbcZFQOkb6UPq70RsRf6mARL+0JnOPF05Or6V8kHyhGEADrdtq6TFWPFKF/+1ss8jE6ESekTk+Zdjpu0pgJSPfmdS9FGIi5ECihy1XTxWNWXj/droy2TlCtP051UPdQkkL16bnJhrKiQA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 4:22=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> wr=
ote:
[...]
>
> By the way, could you help check if this series is OK when it's
> convenient to you? I believe it can bring efficiency improvement on
> multi-NUMA nodes server, and even benefit small RAM system of one NUMA
> node.
>
> [PATCH v6 0/4] skip empty PUD subtrees during aging with a PUD-level Bloo=
m filter

Yes, this series is still on my radar. Sorry for the long delay.
I've been traveling for the past two weeks and only got back
on Wednesday night.

We're already at -rc5, though, so I'm not sure we can still get
this series in for the upcoming merge window.

Thanks,
Barry

