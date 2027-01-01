Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE928606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 20:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQ+vh1zC
Received: by kanga.kvack.org (Postfix)
	id D331D6B00EF; Fri,  1 Jan 2027 15:25:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE2E86B05B1; Fri,  1 Jan 2027 15:25:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD3F06B05B2; Fri,  1 Jan 2027 15:25:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8CD456B00EF
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 15:25:39 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BD056140326
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 20:25:38 +0000 (UTC)
X-FDA: 85609037556.09.4D88DFB
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	by imf05.hostedemail.com (Postfix) with ESMTP id D079A10000E
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 20:25:36 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UQ+vh1zC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf05.hostedemail.com: domain of meakash7902@gmail.com designates 209.85.210.49 as permitted sender) smtp.mailfrom=meakash7902@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798835136;
	b=nrNBOm065UjT2JHW9R2pbCpVC6Lwhr5vaFCk+FvXrTyxEkwd0w27uuli4WyK7JcCe6mn7h
	9YEwVSruB0ssXnhAmSksmSd2x3e2VhaD3DNrT1h+Z+3oafrlm9sbUZTsUj3sbPqxtGOlaZ
	3lK9mk7yx1d00z7TupEtIIaodrVWAow=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798835136;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Wvlv7xdl/ZIy0GiZmd0kNJ1RKorr0Gl/zI3uNIXlaRg=;
	b=Jm0WJq++0mfI01otjI5qv6L8Huevt+yga2Bnw/UkB54S7/+7aY0/U64OtRQdCniFbnrnx4
	PM6+zzk4zj4u2lu38XhNgX457pGSgHK4q6qlX9c02OL54oMyQuXLKJa1Q2IgXaaK0+xVmu
	mRfnOv0RNdam9C8Js+kKPDGAowWxfuQ=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UQ+vh1zC;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf05.hostedemail.com: domain of meakash7902@gmail.com designates 209.85.210.49 as permitted sender) smtp.mailfrom=meakash7902@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8688eee9e57so788467a34.3
        for <linux-mm@kvack.org>; Fri, 01 Jan 2027 12:25:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798835136; cv=none;
        d=google.com; s=arc-20260327;
        b=cJB7eYnZgcVbdysx+EmNlyf3dCOWWoHV9ixfBm5F0qzIneG/aluOh1MpRJM7Fd0HcB
         dqoyYBmCJxOIJjnBkTMvb77dg/Dw0os2zONdlwY9nB9PgtY6mfha2UmwrQREPTs0kKAS
         adfXWAasplK0MYgkg+EvxkKbgpu8lso4b3LVeJuZDhFI6rJ8tsVxeYJv7keo7WaQ8NG/
         1dGIwZsuSNfMYBVYSEGDnvHn1oDFpgzN5Y2bilL8k88bdQgxTWLTgtUOI9Hexfoc/QHn
         aAvl35p6KJ2T2yBLvsUsCnTuQEqxgJefm0qMv/wrf78Mk5IsHq6BGK/D7+3/RSbZkxKX
         1T5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Wvlv7xdl/ZIy0GiZmd0kNJ1RKorr0Gl/zI3uNIXlaRg=;
        fh=YPfJQK7wqkP0ZpBsUDHcgR3mfQikQ7ZNnsY1LLB1NvQ=;
        b=PS1RNEZCb/PyQ4eoIZYYJZey8/GjR+A4H/N/FJHlKjTKkDnLIpKLjPXYmiQcoHiYpc
         Q9lfSGWyxCFgxvYKAh6d8t61lJMvATHU51hXFau4/sTEkNihcIcCfLtCUt91svbgF60C
         j6NQxKtKyocgcOKCDk1KhdXJGdPGc69aousKMx0/ZF8J2SYWGtkq6sW1lpY/X5LVXHFv
         /Am1AywTvLUNtPZGDhu8ciT2guoDwhWyy1VNLdkS/rXbwftfFJLIBCtVpvyP0yBgTssi
         WZKQdQ1UOBKFgJf60PO5O7+6YyRuHFmtLZzx/4MiktQ9XMkhyTa3J8wKAMsBI23o2v6M
         uYSA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835136; x=1799439936; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wvlv7xdl/ZIy0GiZmd0kNJ1RKorr0Gl/zI3uNIXlaRg=;
        b=UQ+vh1zCdgOyhA1QcvtuAabjmGgceGwnc8n32fea+CxHZoK6eoEdJYTzz0I2rhSxAU
         hw4hOv4pPvT0R2kHEcFTSthjWOnsbL3RoypVrQzus4uwkWxG0ZqEVF6GObsPFGPeYI3j
         ec6NgxvUbtzzXZLA9iaQMaNSinys04cMRNtL40BgV2F31nFaZPpLW0hlzwU5jOhcIKfh
         +USdbD3WFPnLmmX5z6Ds7u9vkLL1fXlnW5UaA9jATHrL67hps5637ko3RlX+DWMI0ABZ
         bfjjDO70ieW0Z2kA8PIJs8lHbgrzWDXWhIZch/a8JiHhYij5ApId2noiQvMG3VM80HU6
         NBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835136; x=1799439936;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wvlv7xdl/ZIy0GiZmd0kNJ1RKorr0Gl/zI3uNIXlaRg=;
        b=10ZtndBYR+dAJyUntBxDMb4q3dixPNQZFjcpFu7pD9kkx1oM2kr0km08en2EKnf5Dx
         9EzxHrD1atY/69MPS6qqCnnrvvkZAgnXJ09wAdvnqgahp3IdB9v4ifONrizlvrY3GNiF
         GDTnOdNCZyHBdg5y+QmXOqqXKLhx7lE6LB0w002DX5XqGq8+JSMNlVh/xQjmbM1k7qp3
         vz1AJpUn2Z4OAdaqWnVFa6uB70DCcI0B+63XGjsialPtsRsUU8O+248iJKq6Kbd+7c5v
         zSziaAe7zHNSYJGl+vlWGeYOgGYP+3v+WdrGhVe1izjeQOT9sdu1SxMoW+x7nBpv5xga
         FnMg==
X-Forwarded-Encrypted: i=1; AL+hErFTm2yK9u8cEFEejFIQUq82X2FwHqnF0oCG2ZOP6gcfAR/Hgp7sg6SLkmI7XseCTS/dQcjFMAjefQ==@kvack.org
X-Gm-Message-State: AB4q+uGXhovmFoO0mh3jLalXwMM1+QLtaATVi6iSqK0B3K8V/NqECUu/
	EtyN4p8dX5bqXXO/E+Z95ywiPf6E/qvCH5zOv05mW17EXP9OCVTl8dAlWb4MRcZFcjRsSIyURe4
	LBhRgqDSVMwR5U7iazxt/1zkuG0C4HF98lOsgvnQCJgKSduX29jG5WEV9tyYetJ79nHSAtBM=
X-Gm-Gg: AZFdTZfVYrmws1nECI7EwKmvYSmJ3g7SOGv77+HTXIclPjaaKgmimBgBJopJnDsei6b
	IRTMnFjRbmHYCV8906gZK4tJ55eqoauTl42IhLBPJrrH4x4smuvVpBuNe5LGY/QkG87dCmelSgn
	AUjy4qc07aCwFI7ImrRRWGy/PZpUfwAC1qSN8rdvhlgfSX04+fcwODPI3qyE2B/WZ3CGmcN6qdJ
	hORyit0tsX0Ftgw97RUirKnnMugz17i6V6FkKL7mUzZlJFEaC6yOpuU0uw8FkXnwkZridHVYJNW
	kQvaOqF0UAZe/YDqd6e5RcgcU22BLVF6NhkY4LApqnq5hKFJnq9qdAZGqaxKJpKQ+L91DCYk7Ql
	JB4m+TAEDA2MIHYU3fiSHU6SqXPUQaHL1aIBOA7InIe/ipCNHDVDI+PHdCQ1PfNUWnmpe3FBHm8
	2nr1v5b/QiCTc14bhiLdt7AVg1KLNJQ7z4ErdXCsCIt0GeWj1yNkbvsWAvBvwmhI4B64rQmylCN
	M3wzvKMu7ndbRzebVrgxFlL6Si6yukOsG5dFl+Cw1y8rtIPCZbf0ErmGhL4/KKbUbKZUQEgkBxr
	Ljug59acbb3PRnSk
X-Received: by 2002:a05:6830:2b0e:b0:866:770f:734e with SMTP id
 46e09a7af769-8668403912fmr32776466a34.18.1798835135779; Fri, 01 Jan 2027
 12:25:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
 <DNCMEDJNMXCD.WDPN1I2297KJ@gmail.com>
In-Reply-To: <DNCMEDJNMXCD.WDPN1I2297KJ@gmail.com>
From: Akash Kumar <meakash7902@gmail.com>
Date: Sat, 2 Jan 2027 01:55:24 +0530
X-Gm-Features: Aa3M54oth1bgihTycnXi4KuhVruDPgwgYbXFBjWgx3Bv3N7ooJ1kDCZ-M_vSv0o
Message-ID: <CAH7bVTtnZYaHrvR7_dgiWL=ni950By8EA0SRpx-W5LH9Wd+F2w@mail.gmail.com>
Subject: Re: [Lsf-pc] [LSF/MM/BPF TOPIC] Intake rules for tool-found bug reports
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: lsf-pc@lists.linux-foundation.org, bpf@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	Lsf-pc <lsf-pc-bounces@lists.linux-foundation.org>
Content-Type: multipart/alternative; boundary="0000000000004718a8066407f18f"
X-Stat-Signature: kx98cu6bfuxeti8dbykzphisia5dppam
X-Rspam-User:
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D079A10000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1798835136-388153
X-HE-Meta: U2FsdGVkX1/EV0pp33YolhztOUlitb/6cblgy4nCBa+IjxRKDDnXNJkrjXetnhzIjVoxSj/GfapXg260hGVKajkEunHicBS2L314elhRkWEH+CZlVGYhKSXzZ+QOQzrT7qa/f31BnemUfcX+AFZlZDzoW4MBlWkE2pFX8U7kPMF6anUHy7CdXwXwZMwvbcgq6jjq1DwIhrsQqMVytUGO4vHz84Fxa6pyCoowWjlTcmDGn5O2KHPIvCQJP872+facck3d5ZRL1kAVjiHNkGVJD84hE3nstoxfmtnVDnotykDej+bhrS0LRvoGYLuzEsYNi/XXj3Jy55wDaXIWYCiEdPUO++SeCzi2hOxLhusXyogF5qORQZERJFgxrNLlL9J6VOAqOvP/4Th/Kh4b+RMp88Yb+rasQNtRDb4lkjFBGLdek/qBiCELpL8rC+buEgb1ysOX6wpODZ0cO6qM4xD4M2MXfZC7XH+FHhzlK6tFpTeJeCR2SesXtUpkyay3jjX2j2wJbxJ+2AoDOT4Ot1HzPVitGPBCDpJO3ediFMAg20/IkljUwTnKys+LOzVZkZdX9AmIAgW3w+tjyYJSSJh5E+esplIJLVQ/S5VBmVfke6KQ2X7pMakpt8y/O5cjXDCZGts6gFaqjDiTa8LM/v9OQpAJ9msop4690HhSO1NnSLhSHjpzBuseHyZoHUFFzCRBgqOd8kf9aOgxrg67JqhOY65PvtFh/kncmCRKTWo+DNzxPTJ3VnKip9VdVe1uxdPJMT9VjOKEmBnHV/loLpmT+fANLQWVHhXI+IYRt8TX1GzMrfad4ejE+Va3CoShiAz9BN6kowMv/gJMm/X1bQYLTyCmpEXiO5jpF2+lHiS30E5EiDxjFy6G6S28MOZhhQLWSq/DVnXQSdJtdGtAvHasOnlwarF5trsmU2WLvZAeqDmtoflHdBkmYZs3MD6ykJXF/Vz+ZpFGkfN1awN1pGq
 u2Uk/9Bp
 ye1mHHaMlyJV6GcsiK7HyStT5v3PFT5YX3W1tEz/EnYR13FGFPVkYAI8z1sVbpvB+jzXtBFZBL6DFfdVCsDIWm9ULKkExAwC9eeQxak5eNFgTeTzXxT6Bi9TJciIY+OHcZNqxlc817ewM9tY1VSl3ygVCD927Xy3jisZiRU2+5a2dx+C8WH1dxuRguOXXXaHudCrXU4xHh2oXRZYhTiiyADQgziQKd5Eqzd4RDDfoUBE/agNiUBp34EF7+XXdk2KSUmVV/QH2wOvluVBvCEvv/l8VezEY3rLr//Enx6pOzcleD53J6UlVwSPmyRSSiADTDWP3gTll+3stsvjsbukqNVtEw8YSE7NnYy/nDZ4+kfSxxliBoMA9cjfGzjzOTVZpw+XUEDuad2w0nQziF6J9GY0E+UyYC7nZ+45UBqn2VfJmrmTwabC3kziMd2PKgJps8XBG3T00bAGqhlQ4+RG6leTwiy2Jwc7LXy2jZPEgPujfGb7RHYHdqqiBqBJ/faDCTcUgui3+hscQzPIrscIQ4jI1Ijat9iv79vaZNkY79cHi7Hn3koxUtpIbtndXZp2rZlQn5lxG/uWnvpKgoNZaAdtR8vn3Xtj/CrcS/OYZh/SZHPTiVwcUgtQ1GXcjEU33uest/NipACPFW6stiM8GHsbo+dfcgW1kXmJsCpyHLDiye+K6iOtCWhUGGW4lX+ULGCEglazeqJTVlKfIz9wuPDyR7JafLPjL8EBg0Qmjowcxh5VVk3yJcNgYmjJchMIeyCD4AEX/i0/HJnGgHzJCNB1UTFQF5r19o/CNlUJDgbs/b70CpCSOKn6Q8OyCXA1/w0tzhqJYkdbC+Uw+w+KdaE+6GheiE6/otiDjCYkIqExoQwey19sGPCNoI4Hw8VP5FVNb3KzB3iJ0+YCXneH4nEKOEOW/EAk4hxmJAwF/antMAJg0R9yaiu2fUUo4vFhR15fzqkkMX0tDhPEaa2la7WnEGTgm
 PfCvjN0P
 jTttdG1fvwfcyT3Uidn0Uw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004718a8066407f18f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=F0=9F=98=82

Akash Kumar reacted via Gmail
<https://www.google.com/gmail/about/?utm_source=3Dgmail-in-product&utm_medi=
um=3Det&utm_campaign=3Demojireactionemail#app>

--0000000000004718a8066407f18f
Content-Type: text/vnd.google.email-reaction+json; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

{
  "emoji": "=F0=9F=98=82",
  "version": 1
}
--0000000000004718a8066407f18f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><p style=3D"font-size:50px;margin-top:0;margin-bottom:0">=F0=9F=98=82<=
/p><p style=3D"margin-top:10px;margin-bottom:0">Akash Kumar reacted via <a =
href=3D"https://www.google.com/gmail/about/?utm_source=3Dgmail-in-product&a=
mp;utm_medium=3Det&amp;utm_campaign=3Demojireactionemail#app">Gmail</a></p>=
</div>

--0000000000004718a8066407f18f--

