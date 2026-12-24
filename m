Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0277C606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 20:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Tumxktnc
Received: by kanga.kvack.org (Postfix)
	id E57BF6B05B5; Thu, 24 Dec 2026 15:47:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E084D6B05B7; Thu, 24 Dec 2026 15:47:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D1F266B05B8; Thu, 24 Dec 2026 15:47:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9ED266B05B5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:47:58 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1C4D0A0362
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:47:53 +0000 (UTC)
X-FDA: 85580063226.14.2E6814D
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf20.hostedemail.com (Postfix) with ESMTP id 2F07C1C000A
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 20:47:51 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.s=20260707 header.b=Tumxktnc;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of slava@dubeyko.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=slava@dubeyko.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798145271;
	b=bT2vybJIWkPQ44zmLj0vspCIvX3WEUfgVUwYI9C6ful+44IH8wKQG52cMvWiyQ98JHm32I
	IdTKjf0Nc9ZG9+EbI+X0vscE5rhtP/swK7A0JdLb7NWOvDWlLDs9hP0AW4OQxwzAhhsF4N
	cAdcO2ZWZ2cEU72m1uckaN4pUhPs5+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798145271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
	b=m64VvlxaxAL1/6B389ZgxTQV4rfkWWh/yzAUuSvB+k0d+Mr7n+8dCJ3aB8AnGihfKIa5hA
	UfxU6FI67seCTD2gr1O8emCC7360gEqBgT/FQ802UlPvZ5rXzMRtRI8WCS17nlfqYuR3Hw
	QpJrQg4ojZhY8bMnXeSTFtYQFScYg6o=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.s=20260707 header.b=Tumxktnc;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of slava@dubeyko.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=slava@dubeyko.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b9149a795dso28393167b3.0
        for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798145270; x=1798750070; darn=kvack.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=TumxktncAcYS4Pyr6pRzzgo0SriXxueu1V6+9E3ZOao3GiT5O6tpU9k1R9Hm+qCA5/
         1Kk/QmVRPJzHxsWr5reU8cAhObKQTdxdWFwbKAOZkN5DKmmqIrLP3Iq42LA5rzF40FoW
         43ts/2fn0tdqhwQ5T8D29Zbv6HjSouBg6C19fK2NQZ0WEdkaAHvT9/waSW1Ccq/NEqM/
         7HRspEPyNebE9bNXLvpBB6wdz0I/hhgHcO3fUFQeriYihJxUNGts3/AVkt16iUt4SKpb
         zgm7c4Up4fgUsZq3FqGvVtbLFHUkt0QJIxZaVM/9qXW520//3wau1T9QpwMUCjS4rcFz
         v2ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798145270; x=1798750070;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvovoAt1aFo0f5Nnu3FmKjWbgWW7GSr4QDG7RFicMvU=;
        b=kmmzsHUI0w2Mp8lztytfSsiGtcu0Jv5buc6hvHz7WYxTmcXWj1fzqNeR0j+QsggZ37
         4FY+umlTvm8KMQoZE1kO8tE3dclmPuaj6nHeOzxGlvwgj3xWMzfSd3looKLTvwDq1c9s
         cYZVpw/Ko7hXwNgncRJg+Fh6ZatWMRFa9+uiJSAxlu+3X/4KJBmUfDfCnlLFqT7S1mKV
         +XCc0Sf3fgZE85Isf/h+4BiI+4Y1MxpKicEcGizT5oj8AoXA5ZeanLwnYk8usYAJJEEc
         qs4L9k4KvgrYoc3NxPfoVtrUFD3DNmlupfDrjf9/7zsDDdbqv7YMZsqwQjI3BoOMpkpi
         5clw==
X-Forwarded-Encrypted: i=1; AL+hErGSSRZL3gmWqRGGVbLiXctIsYYR3gYZpVlkh+3aaxdzyzXdjlRVeJD9JmWHXTpslPYoCl+PlHQK5g==@kvack.org
X-Gm-Message-State: AB4q+uGfz1b6ohNYMJjt19bjYtVpnPnMWbOWqTnW7lAo859m//b44BmT
	O7tt5ysi9UKcKFmDbDb3H6nP2wcf6TAUXbIPaKuERKAerDNxcOhmnHfW2rMMbxGgiOw=
X-Gm-Gg: AZFdTZdngPNPpskTvGwpASUMm5+j1TKxr0yw/2lks8wOZgwa0+B1XFZXXHSzuTrVIfc
	6FLOq4aXFwcfWsgAF4+ePAQ/4/wV5zwUirBTWMKr9VP2G05JhrEUUCTv1ossiYPqReq+WYw79xo
	nNASohUtBxaRoWDIH21asWa5oj35AuF8O0ZZgOjK+h4jk5ErjiYjhDlkJJX4IHJEUpjysZRcrVO
	2INfxRMC3q6I99+c18Xk6eop3mAs2SQ5Ipx1cxL/quyK7EJPTU2T4cCBn+G6z0cg26uiS3sv3mS
	a/OUpNN3057s/Ollna8VGOxbLwCFeOG+PujK6EX5AVcStO6nc8Qha3ttNXRNdypzW5+NxMRitWf
	cPjN/Yd657ICVlISpIEprbEYFFju1NjjT84MU3HVVyHn2y+q54TurUOvgS8j2trCNiVwWVRKVda
	V2tAswlcBgAymofWtQWNimww/RyT7yb+3qW3uoRGHK8xXYCog2vjp49kpXns96Jn7RmlSEz2hic
	OYqLAAlaV2/NboVmXwMFyrWpKOwTNAo0TxuipNZavlpYe75BJbtpeXmPBMdvX2xUMMzHQGx1iMT
	oyh4E7XBGm7ACZebPLt+L1QO71J7Ry8U/TIajDo4YNSI3YDsd0mrWZQnK3mabhE/CYZBZOnxZJS
	3XPixbZ0QUsqX9SZjVL6aDubc7vXvawR0Wuu5GUkzL72XRS9xPr6n1WfDlpA/DpHeYioRNiRCVZ
	iozHh3BEmyJBiMMqaui4O+xg9JPRlQgU1Ka9qOUkCu
X-Received: by 2002:a05:690c:3588:b0:8b9:3d80:5505 with SMTP id 00721157ae682-8b93d805d4emr9603647b3.57.1798145270343;
        Thu, 24 Dec 2026 12:47:50 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:95d9:7534:f9c0:a9e0? ([2600:1700:6476:1430:95d9:7534:f9c0:a9e0])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm58310087b3.43.2026.12.24.12.47.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:47:49 -0800 (PST)
Message-ID: <defdab3b829681cdcaea5db51f69e70f3b648f2e.camel@dubeyko.com>
Subject: Re: [PATCH v2 04/10] nilfs2: reject directory growth beyond max
 file size
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, jack@suse.cz, 
	konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 12:47:48 -0800
In-Reply-To: <20261223225121.304-5-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
	 <20261223225121.304-5-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: pbjk9a3bp4hra6h4ebqnnstrynrm3nzf
X-Rspamd-Queue-Id: 2F07C1C000A
X-HE-Tag: 1798145271-86024
X-HE-Meta: U2FsdGVkX18qDStU1/na2QuhHOPhFx1kRxp10h+ERj0nsrAc+zjkHepVTE3/UAjMJmBmNg9xPfGmq3cWsAawawH4zj8pft0a6TOY1K5ez8yTT6vSwb91BEznxmvFht/M4c+o2GnElADO3dFJ26huNroKpddk0VJ3qfrlbRBI6LinuABQ7rSEX19BRg4T+z9NYNntAkDASuODRED2ZyuTmL/aHQnOmH+GRTxX5PvagP8eBdCPrtyXF49qMrwzdOwsG/0FIwnWRgw5bhAIa9lI3WfvmYDgsnEEXPLwhjOwYUxpCKDbKwZCVfagICaF6I/68R6HWa6YT8d21+3WRv/8tEYpgejm6SYyWI6Sem/nIQJ1fjPZZE5qEaalR4e1+2Isd6gWutmZSvB3QYzzAJK9RJdrSk7frhEEdPINpxjfX1mMOz2aDrl/khGlkUkaJAJWaggSGQUAPzZoploWUyPcmFazdM1v1430Oh04D868PpfjCol8REKpyd7NSvWs161uHtx6lxv4y/kf2mNFHkcq/3YkYsmqUHvFv1H8EnLiDWOeZ4gayf/0ruaOihgkiH2s8VQ2EKlsJf8SV0OTzOgQJtmNS9Jna91EVQ2SIlHJBftcQxUbqalDruCo3z7H/iGwcMaO/pnN7LTDeVKj8YxeModoggZMADPOlkGiT/z08cg3EjNRyi1r5fXEzENoMYJV67GtCcUH2qic+2MgTKHCXAw7S5xsUwsqar8C5xQlReawaRLj8Fw15wPBmDAuCYk6lq+D+JBrqNc4jN4emgff9O5laXdZU4ncfpjp1eu3sMmUDv76/rdfaAvGeA6ZYpoN8spJNH8IqKgzXjjmk1NDUwJSoJM2/ScSOyjCU0hfnhDMTLsEO7zDjaCPts3hgo4ROZ/9NRNPOkD/89QqiMo4+w/b8b/188yWgzjSwLdgLoA9ywETRa9udiOFNOtRlccDXDdICgwKbKPHSiyTSy6
 aArWR5wp
 18WDCF6Ho0YnTVbjqt1mRJxbjOIfwRNAgqyDhlIvm+vhfD/U1u7EY/LhhcNZYUrOeHxNtii2B7KvT/tHUlBA2jGlYT/EF9vCn5N5S8VojsRKqQD87jNI8F11bGkxHQEjZZfgeIu07x1Wt0cNcLwMzVnO9xICmbxs5EiZduR9PUOmb3RRWK5y4iGex6WLPWMkBLwI1guw5D1uZ03T2IcEuFq30VVry7b2ec81o7Gg7pPw9yhpVFuulpLMeA8m399rA4ygD6QPai199n86NxfJkf0ritxGiKPONBZm3nWTDMgJqolzARo3DHBnP3UdVIKTodIezEC3va3njMmmt5iLltGxMsOgkLrnU/CpnnJ6iBrfldJSoAaSbhV56Jd+CEt+sV2KMQ8sb2I7uvb4QSpWFAx3IVxMXKrXyPzhETcBG6XTk8OWZGmZZzM/HBYelUYSYJSawg1AUhTrhKvnH7bwFgU/mZMha1wxJ01aepVwo0gA24eN37iCWtYXVT8vIrDA6C7grMRhvls3WnhWVL0h2h2JdJFxBV0U26vMf9PIJMqMvylIGR2nIV/DtJQNFlT/7Q+khUzgxuOAge7czqBYQGLqASdkrYlBwc6FxSnznKl9MTEOZrs9Y5Zbg1KXg/TFNeOEtiI2Dg76SGu+OUFRixvYnbGf54/Mm6Kf1KnSBohjENadlWCuZZksmf8vmXRczf1SO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-24 at 01:51 +0300, Nikolai Dokutovich wrote:
> nilfs_add_link() appends a new chunk at dir_end without checking
> s_maxbytes.=C2=A0 With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-
> bit
> kernels dir_pages() returns ULONG_MAX, so the "for (n =3D 0; n <=3D
> npages;
> n++)" loop can reach the page at EOF (n =3D=3D npages) and append a chunk
> there.=C2=A0 That extends i_size past the limit; on the next call
> dir_pages()
> wraps to 0, so the grown directory is treated as empty.
>=20
> Refuse to append a chunk when it would make the directory exceed
> s_maxbytes and return -ENOSPC.

It would be good to mention that this check also ends the
"for (n =3D 0; n <=3D npages; n++)" loop when npages is ULONG_MAX.
Otherwise, n would wrap to zero and the loop would never end.
-ENOSPC is consistent with ext4, which returns it when a directory
reaches its size limit.

>=20
> Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 4 ++++
> =C2=A01 file changed, 4 insertions(+)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 30e2ffc13a33..cfb51aeed3e4 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct
> inode *inode)
> =C2=A0		kaddr +=3D folio_size(folio) - reclen;
> =C2=A0		while ((char *)de <=3D kaddr) {
> =C2=A0			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb-
> >s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
> =C2=A0				/* We hit i_size */
> =C2=A0				name_len =3D 0;
> =C2=A0				rec_len =3D chunk_size;

This looks good to me. It is reachable only with a directory of about
16 TiB on a 32-bit kernel, so it is hardening, and it is fine without a
stable tag.

I tested it together with the whole series, see my reply to patch 3.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.

