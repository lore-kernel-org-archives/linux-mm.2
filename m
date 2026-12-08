Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9D4C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLLltEdx
Received: by kanga.kvack.org (Postfix)
	id 066436B00EF; Tue,  8 Dec 2026 07:14:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03E0B6B05B1; Tue,  8 Dec 2026 07:14:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E995D6B05B8; Tue,  8 Dec 2026 07:14:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8463E6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:14:04 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1C8BEA8A65
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:14:04 +0000 (UTC)
X-FDA: 85520707608.08.655A58E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 59108180014
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:14:02 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TLLltEdx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732042;
	b=1XJQaArlaLQmHDWJDd8CDtDvqCNTlt2gFQAjHcfbncG5qsu2nKus1VkvGLbQQ1JOpyfb7T
	jZ9LwhvaypA9/IbzdDGIv+MfY27MKAd11yCGYv+NOluciJXLjmjgVjvktkNnvZnRk0NOJ0
	pf6QWp6ZMqloLvYi8oIQOfcLhfTYwxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732042;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DDKIvD4cScew8MBcEy+t1oFbB5b6AAegq8wn2gqxpv4=;
	b=tz14BvthRJJqpoWJwEGXGLaouO9ihJagaK2YJgqGTmbijzDfzmLz7Cp5iNkF2a9973qtQ5
	uzMxrzzbwZB+c2ORwkOtAo/X/AWLUCnMCaZZCyVFYU4S/xVGRKV3t1dVYEwPgy7dDdWQVL
	sviAKANPEBPFJC5XdbpSLqP2KGYejBw=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TLLltEdx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86AB842B39;
	Tue,  8 Dec 2026 12:14:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24411F0092B;
	Tue,  8 Dec 2026 12:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732041;
	bh=DDKIvD4cScew8MBcEy+t1oFbB5b6AAegq8wn2gqxpv4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TLLltEdx657ed03nS3eKUcHDMpFKuClicdFI90h1qxJqeZ8x9m06FfWad4EjwoLtK
	 KpMcMDjAhXW11NWpwpfOYCUTxJTFzDIS8K4mqJod8MR3SUBjSdaL2bf6v6R3tLJorQ
	 P0zJNh3o1BsHs4qTNT2PdXDj1bPF1W7+LqdEOQj1BmshHEm4CcO+l1aHn3mgEF51/w
	 fGYeQ1L4s9IeGJ9UUfP0/RemezeAW/ee12ladZp6M8LI1PgH0wppm5yz0ytAgj5pK3
	 JwnwnsMjaEtU0PisPUWs19DJ0ZgN/Dg+6Xee3FjLKL/NLP2GETGqR0GPui+jq7nyVm
	 E7TJbAS77U6zA==
Message-ID: <94ff07bd323271bb97085ddff36487da4277e73f.camel@kernel.org>
Subject: Re: [PATCH 2/5] mm: take a folio off WB_DONTCACHE_DIRTY only if it
 was counted there
From: Jeff Layton <jlayton@kernel.org>
To: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
  Jan Kara <jack@suse.cz>, linux-mm@kvack.org, Christian Brauner
 <brauner@kernel.org>, 	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	linux-nfs@vger.kernel.org
Date: Tue, 08 Dec 2026 07:13:59 -0500
In-Reply-To: <20261208040551.94273-3-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
	 <20261208040551.94273-3-snitzer@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=mQINBE6V0TwBEADXhJg7s8wFDwBMEvn0qyhAnzFLTOCHooMZyx7XO7dAiIhDSi7G1NPxw
 n8jdFUQMCR/GlpozMFlSFiZXiObE7sef9rTtM68ukUyZM4pJ9l0KjQNgDJ6Fr342Htkjxu/kFV1Wv
 egyjnSsFt7EGoDjdKqr1TS9syJYFjagYtvWk/UfHlW09X+jOh4vYtfX7iYSx/NfqV3W1D7EDi0PqV
 T2h6v8i8YqsATFPwO4nuiTmL6I40ZofxVd+9wdRI4Db8yUNA4ZSP2nqLcLtFjClYRBoJvRWvsv4lm
 0OX6MYPtv76hka8lW4mnRmZqqx3UtfHX/hF/zH24Gj7A6sYKYLCU3YrI2Ogiu7/ksKcl7goQjpvtV
 YrOOI5VGLHge0awt7bhMCTM9KAfPc+xL/ZxAMVWd3NCk5SamL2cE99UWgtvNOIYU8m6EjTLhsj8sn
 VluJH0/RcxEeFbnSaswVChNSGa7mXJrTR22lRL6ZPjdMgS2Km90haWPRc8Wolcz07Y2se0xpGVLEQ
 cDEsvv5IMmeMe1/qLZ6NaVkNuL3WOXvxaVT9USW1+/SGipO2IpKJjeDZfehlB/kpfF24+RrK+seQf
 CBYyUE8QJpvTZyfUHNYldXlrjO6n5MdOempLqWpfOmcGkwnyNRBR46g/jf8KnPRwXs509yAqDB6sE
 LZH+yWr9LQZEwARAQABtCVKZWZmIExheXRvbiA8amxheXRvbkBwb29jaGllcmVkcy5uZXQ+iQI7BB
 MBAgAlAhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAUCTpXWPAIZAQAKCRAADmhBGVaCFc65D/4
 gBLNMHopQYgG/9RIM3kgFCCQV0pLv0hcg1cjr+bPI5f1PzJoOVi9s0wBDHwp8+vtHgYhM54yt43uI
 7Htij0RHFL5eFqoVT4TSfAg2qlvNemJEOY0e4daljjmZM7UtmpGs9NN0r9r50W82eb5Kw5bc/r0km
 R/arUS2st+ecRsCnwAOj6HiURwIgfDMHGPtSkoPpu3DDp/cjcYUg3HaOJuTjtGHFH963B+f+hyQ2B
 rQZBBE76ErgTDJ2Db9Ey0kw7VEZ4I2nnVUY9B5dE2pJFVO5HJBMp30fUGKvwaKqYCU2iAKxdmJXRI
 ONb7dSde8LqZahuunPDMZyMA5+mkQl7kpIpR6kVDIiqmxzRuPeiMP7O2FCUlS2DnJnRVrHmCljLkZ
 Wf7ZUA22wJpepBligemtSRSbqCyZ3B48zJ8g5B8xLEntPo/NknSJaYRvfEQqGxgk5kkNWMIMDkfQO
 lDSXZvoxqU9wFH/9jTv1/6p8dHeGM0BsbBLMqQaqnWiVt5mG92E1zkOW69LnoozE6Le+12DsNW7Rj
 iR5K+27MObjXEYIW7FIvNN/TQ6U1EOsdxwB8o//Yfc3p2QqPr5uS93SDDan5ehH59BnHpguTc27Xi
 QQZ9EGiieCUx6Zh2ze3X2UW9YNzE15uKwkkuEIj60NvQRmEDfweYfOfPVOueC+iFifbQgSmVmZiBM
 YXl0b24gPGpsYXl0b25AcmVkaGF0LmNvbT6JAjgEEwECACIFAk6V0q0CGwMGCwkIBwMCBhUIAgkKC
 wQWAgMBAh4BAheAAAoJEAAOaEEZVoIViKUQALpvsacTMWWOd7SlPFzIYy2/fjvKlfB/Xs4YdNcf9q
 LqF+lk2RBUHdR/dGwZpvw/OLmnZ8TryDo2zXVJNWEEUFNc7wQpl3i78r6UU/GUY/RQmOgPhs3epQC
 3PMJj4xFx+VuVcf/MXgDDdBUHaCTT793hyBeDbQuciARDJAW24Q1RCmjcwWIV/pgrlFa4lAXsmhoa
 c8UPc82Ijrs6ivlTweFf16VBc4nSLX5FB3ls7S5noRhm5/Zsd4PGPgIHgCZcPgkAnU1S/A/rSqf3F
 LpU+CbVBDvlVAnOq9gfNF+QiTlOHdZVIe4gEYAU3CUjbleywQqV02BKxPVM0C5/oVjMVx3bri75n1
 TkBYGmqAXy9usCkHIsG5CBHmphv9MHmqMZQVsxvCzfnI5IO1+7MoloeeW/lxuyd0pU88dZsV/riHw
 87i2GJUJtVlMl5IGBNFpqoNUoqmvRfEMeXhy/kUX4Xc03I1coZIgmwLmCSXwx9MaCPFzV/dOOrju2
 xjO+2sYyB5BNtxRqUEyXglpujFZqJxxau7E0eXoYgoY9gtFGsspzFkVNntamVXEWVVgzJJr/EWW0y
 +jNd54MfPRqH+eCGuqlnNLktSAVz1MvVRY1dxUltSlDZT7P2bUoMorIPu8p7ZCg9dyX1+9T6Muc5d
 Hxf/BBP/ir+3e8JTFQBFOiLNdFtB9KZWZmIExheXRvbiA8amxheXRvbkBzYW1iYS5vcmc+iQI4BBM
 BAgAiBQJOldK9AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRAADmhBGVaCFWgWD/0ZRi4h
 N9FK2BdQs9RwNnFZUr7JidAWfCrs37XrA/56olQl3ojn0fQtrP4DbTmCuh0SfMijB24psy1GnkPep
 naQ6VRf7Dxg/Y8muZELSOtsv2CKt3/02J1BBitrkkqmHyni5fLLYYg6fub0T/8Kwo1qGPdu1hx2BQ
 RERYtQ/S5d/T0cACdlzi6w8rs5f09hU9Tu4qV1JLKmBTgUWKN969HPRkxiojLQziHVyM/weR5Reu6
 FZVNuVBGqBD+sfk/c98VJHjsQhYJijcsmgMb1NohAzwrBKcSGKOWJToGEO/1RkIN8tqGnYNp2G+aR
 685D0chgTl1WzPRM6mFG1+n2b2RR95DxumKVpwBwdLPoCkI24JkeDJ7lXSe3uFWISstFGt0HL8Eew
 P8RuGC8s5h7Ct91HMNQTbjgA+Vi1foWUVXpEintAKgoywaIDlJfTZIl6Ew8ETN/7DLy8bXYgq0Xzh
 aKg3CnOUuGQV5/nl4OAX/3jocT5Cz/OtAiNYj5mLPeL5z2ZszjoCAH6caqsF2oLyAnLqRgDgR+wTQ
 T6gMhr2IRsl+cp8gPHBwQ4uZMb+X00c/Amm9VfviT+BI7B66cnC7Zv6Gvmtu2rEjWDGWPqUgccB7h
 dMKnKDthkA227/82tYoFiFMb/NwtgGrn5n2vwJyKN6SEoygGrNt0SI84y6hEVbQlSmVmZiBMYXl0b
 24gPGpsYXl0b25AcHJpbWFyeWRhdGEuY29tPokCOQQTAQIAIwUCU4xmKQIbAwcLCQgHAwIBBhUIAg
 kKCwQWAgMBAh4BAheAAAoJEAAOaEEZVoIV1H0P/j4OUTwFd7BBbpoSp695qb6HqCzWMuExsp8nZjr
 uymMaeZbGr3OWMNEXRI1FWNHMtcMHWLP/RaDqCJil28proO+PQ/yPhsr2QqJcW4nr91tBrv/MqItu
 AXLYlsgXqp4BxLP67bzRJ1Bd2x0bWXurpEXY//VBOLnODqThGEcL7jouwjmnRh9FTKZfBDpFRaEfD
 FOXIfAkMKBa/c9TQwRpx2DPsl3eFWVCNuNGKeGsirLqCxUg5kWTxEorROppz9oU4HPicL6rRH22Ce
 6nOAON2vHvhkUuO3GbffhrcsPD4DaYup4ic+DxWm+DaSSRJ+e1yJvwi6NmQ9P9UAuLG93S2MdNNbo
 sZ9P8k2mTOVKMc+GooI9Ve/vH8unwitwo7ORMVXhJeU6Q0X7zf3SjwDq2lBhn1DSuTsn2DbsNTiDv
 qrAaCvbsTsw+SZRwF85eG67eAwouYk+dnKmp1q57LDKMyzysij2oDKbcBlwB/TeX16p8+LxECv51a
 sjS9TInnipssssUDrHIvoTTXWcz7Y5wIngxDFwT8rPY3EggzLGfK5Zx2Q5S/N0FfmADmKknG/D8qG
 IcJE574D956tiUDKN4I+/g125ORR1v7bP+OIaayAvq17RP+qcAqkxc0x8iCYVCYDouDyNvWPGRhbL
 UO7mlBpjW9jK9e2fvZY9iw3QzIPGKtClKZWZmIExheXRvbiA8amVmZi5sYXl0b25AcHJpbWFyeWRh
 dGEuY29tPokCOQQTAQIAIwUCU4xmUAIbAwcLCQgHAwIBBhUIAgkKCwQWAgMBAh4BAheAAAoJEAAOa
 EEZVoIVzJoQALFCS6n/FHQS+hIzHIb56JbokhK0AFqoLVzLKzrnaeXhE5isWcVg0eoV2oTScIwUSU
 apy94if69tnUo4Q7YNt8/6yFM6hwZAxFjOXR0ciGE3Q+Z1zi49Ox51yjGMQGxlakV9ep4sV/d5a50
 M+LFTmYSAFp6HY23JN9PkjVJC4PUv5DYRbOZ6Y1+TfXKBAewMVqtwT1Y+LPlfmI8dbbbuUX/kKZ5d
 dhV2736fgyfpslvJKYl0YifUOVy4D1G/oSycyHkJG78OvX4JKcf2kKzVvg7/Rnv+AueCfFQ6nGwPn
 0P91I7TEOC4XfZ6a1K3uTp4fPPs1Wn75X7K8lzJP/p8lme40uqwAyBjk+IA5VGd+CVRiyJTpGZwA0
 jwSYLyXboX+Dqm9pSYzmC9+/AE7lIgpWj+3iNisp1SWtHc4pdtQ5EU2SEz8yKvDbD0lNDbv4ljI7e
 flPsvN6vOrxz24mCliEco5DwhpaaSnzWnbAPXhQDWb/lUgs/JNk8dtwmvWnqCwRqElMLVisAbJmC0
 BhZ/Ab4sph3EaiZfdXKhiQqSGdK4La3OTJOJYZphPdGgnkvDV9Pl1QZ0ijXQrVIy3zd6VCNaKYq7B
 AKidn5g/2Q8oio9Tf4XfdZ9dtwcB+bwDJFgvvDYaZ5bI3ln4V3EyW5i2NfXazz/GA/I/ZtbsigCFc
 8ftCBKZWZmIExheXRvbiA8amxheXRvbkBrZXJuZWwub3JnPokCOAQTAQIAIgUCWe8u6AIbAwYLCQg
 HAwIGFQgCCQoLBBYCAwECHgECF4AACgkQAA5oQRlWghUuCg/+Lb/xGxZD2Q1oJVAE37uW308UpVSD
 2tAMJUvFTdDbfe3zKlPDTuVsyNsALBGclPLagJ5ZTP+Vp2irAN9uwBuacBOTtmOdz4ZN2tdvNgozz
 uxp4CHBDVzAslUi2idy+xpsp47DWPxYFIRP3M8QG/aNW052LaPc0cedYxp8+9eiVUNpxF4SiU4i9J
 DfX/sn9XcfoVZIxMpCRE750zvJvcCUz9HojsrMQ1NFc7MFT1z3MOW2/RlzPcog7xvR5ENPH19ojRD
 CHqumUHRry+RF0lH00clzX/W8OrQJZtoBPXv9ahka/Vp7kEulcBJr1cH5Wz/WprhsIM7U9pse1f1g
 Yy9YbXtWctUz8uvDR7shsQxAhX3qO7DilMtuGo1v97I/Kx4gXQ52syh/w6EBny71CZrOgD6kJwPVV
 AaM1LRC28muq91WCFhs/nzHozpbzcheyGtMUI2Ao4K6mnY+3zIuXPygZMFr9KXE6fF7HzKxKuZMJO
 aEZCiDOq0anx6FmOzs5E6Jqdpo/mtI8beK+BE7Va6ni7YrQlnT0i3vaTVMTiCThbqsB20VrbMjlhp
 f8lfK1XVNbRq/R7GZ9zHESlsa35ha60yd/j3pu5hT2xyy8krV8vGhHvnJ1XRMJBAB/UYb6FyC7S+m
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 59108180014
X-Stat-Signature: pnnxw7wqeq1yf1zp1g7nd61rufjxbbzt
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796732042-76823
X-HE-Meta: U2FsdGVkX18wdghcmq8+xsthxs+z7thomsZZCanCA7l3J/fqbZH6ocQR2WiRYvv2vtEFXeqSX91heQUcmkCrp/ejdZeVOKvwv15jwNv1ZqdgL9Gy0EoQq9REIJX9qcwG9d6QjGPGFi6SeEXbbQmr3BmnPJgKQIkMWRYxBbuPrwpl/5pNyMuL53CDTa0Pgq6Ee9BuQPoknF3PXhtPs6MD2v4i/zqL7NsHkFsikl11YxXjj2X4Z2YRTRdXdON1t/MOVT5qWG6MyOYVzuK7kUQlZELQAiSLbKOTADgy/7ybe3hCaI8D9cMZqw6fcO+lI1q4Pnhs62vLU/wSVuizltorDd5WZah06/W2ySJ90Gl5qcpp1Xq64Zz21KYQx5aSfNHhUg+PjMGhPPL+6Ms9Dq46QTP6usoPcIGpr9foRFyfV++tDfsva5T9K6bmVL/yCi6I/CTZQZEdErBhN05f1G++nj/QKobG8uAny2v1Msnjfe9lGrZduzVxfYZsMupKdZu9Lgc4NEfZ/0T5+M2BDLUJF/hDmSztWswY+Q2qZ5ylnt8RNPazV7qyJTanoHwt3d6qljPWzvw1KCopQeZ0htlcyJ7+8ZoLSSUO7XtdGShh3vGO9stTkTGXIJ8FDcCWqiklTueqEEgghP4pOi3yfoDrbwCcsBrX0iv2cf8SczbGEQSH5M90CVKgNqvbIDGTma5Rnd15tKUoQvhNdKrGrxT9gHnV4tgRd1tCrENpFRhOH3zatKnG4M+GZFAvgBrmTdi/jqHD+ikSvBXo0Vs0P6sAOnJFh8vFovk3d8iEDPqKRqT78Vip635QzpomEcXPOG5SPFTudGzIZJVK74Lo6e4TGjCoJCbX586Rmg2itahprUMUFeHG7mRknVjpvGaEdfXMSvOblvBL3tqwsGDST5fw+cG+tGRXaVMYvrHPle4KNmv8RsRLbrnFkzTKikhGMmhUDYUk5zTAD8qzWhOuc99
 1Evj+G6o
 7SgRZbQa9xCQ2LpVpBm5e86K1468eHNtvDvrFbVgFvnACDtdZzzy4NZY9kcf07ioAndTq/lot5xLntSR27IV+oxUw6XcPN+T2hNoox/5Cu+0q+z9XRfiMZVbQMz3963Ks6BzJJd+gocpP3FPkFr4HhpmK8w8CO22cee226Lr4bAN28/TQqfTSCJFWu7dAj5XEA85uX4pzmInrw74hgDr/6Uei8S2wp+LFv6LUT1fEbgiz3aCHZVrbsr8GJ6DBxEMDYRu4fTFVZytTcGybANFtbmTxKMC3W5ow5KzLF9XV6wboXxMDTjU/UWrvRhcgXhmE279uVODZowmoXFYNhj4ZBKR8M8L6BZ6F7TzDdXipkHZKBR3cbD4/KoT6BBKFBlTBY+ubu9CHNdgzvwI1FrpiPEGNgmhMbwZ/HY4KEs0j0+EfnJs5CxvdziJ0ZYzlSmYFk2JGiEU+gks2BrarmIGKxhmE0aXP7slVu4A5eBvLvEz5yg0zHNsBGWfeJCId6ElyCL+imO4ROLwaeM7pP20bXMVq7aVuZI+1mHbLo2/WGircBWg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Comment from Chuck's sashiko. It might be a reasonable optimization,
but can likely wait for a follow-on patch if so:

-----------------8<----------------

Thank you for your contribution! Sashiko AI review found 1 potential issue =
to consider:

- [Medium] mm: clean dropbehind lookups take the mapping-wide XArray lock
--

commit 8877e2d528e955e207a8cac49bba5c2994542cea
Author: Mike Snitzer <snitzer@kernel.org>

mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there

This commit serializes clearing dropbehind with dirty accounting using
the folio and i_pages locks, checking both the dirty bit and dirty tag
before decrementing WB_DONTCACHE_DIRTY.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 26f776e679ab..fd79ca97cc75 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c

[ ... ]

> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	if (folio_test_clear_dropbehind(folio) && folio_test_dirty(folio) &&
> +	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
> +		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
> +			    -(long)folio_nr_pages(folio));
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);

[Severity: Medium]
Could clean dropbehind folios avoid taking mapping->i_pages here?
DONTCACHE readahead produces clean dropbehind folios, so parallel cached
faults on distinct prefetched folios now serialize on this mapping-wide
lock despite needing no dirty-accounting adjustment.

This is a locking scalability regression from the previous flag-only
clear for clean folios; its throughput impact has not been measured.

--=20
Jeff Layton <jlayton@kernel.org>

