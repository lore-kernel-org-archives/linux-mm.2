Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BE52606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=J4Ajx1w4
Received: by kanga.kvack.org (Postfix)
	id 502D16B05BE; Fri,  4 Dec 2026 02:54:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 48E116B05C1; Fri,  4 Dec 2026 02:54:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 32BB46B05C3; Fri,  4 Dec 2026 02:54:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08F006B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:54:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 94C7DA74E1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:54:24 +0000 (UTC)
X-FDA: 85505538048.13.5B2D0D2
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7B574120005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:54:22 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=J4Ajx1w4;
	spf=pass (imf29.hostedemail.com: domain of wqu@suse.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=wqu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370862;
	b=EZo0oF7Z+6xbJjq+hZIMbASLi/rQ750ABSjgD4XbLr4sujbbGfdAiOR8SSHlPLBrJkVqMV
	iPSHYg462Ne5/c0DrQc77HAt2MOxwtMPC0NmOGTwPBQoCStz3ZStqU8Mry5XBr+EpJuhap
	J2H4BEm1Acz86Fan92X8NFZj2lAS5bs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LmCxjfw6rpWBbBdUG69XeiCLE2rIqKATpwAfbne8SxU=;
	b=cQ+a8q/o8MyBC8N3fILxGc9lXpYZ00dGjJCT2g3LqNycQt2tYVz8catCnLlbXprbJluqtz
	vWebtNzI7JZF5wEP22QBnEinrBlP2g2S/YrplP9amsxqO0nDFf4N3an6MolrJAvkDXSK6C
	l1kchmRkOpPMdmHM6xp+CspQon1Izt0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=J4Ajx1w4;
	spf=pass (imf29.hostedemail.com: domain of wqu@suse.com designates 209.85.218.51 as permitted sender) smtp.mailfrom=wqu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d5b2db4bbso122904466b.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796370861; x=1796975661; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmCxjfw6rpWBbBdUG69XeiCLE2rIqKATpwAfbne8SxU=;
        b=J4Ajx1w4tQ4ucmkaxvv2cv7Zk0U56U522ahGOdUOqGcNBmh3IFRaI09KJZMwJ5lM6h
         c6oarZ46BExRhWrb6byCYCw3p3IXlf2FWVoq6ZzPZrGOmKkCWX3gd2cQbOe7hd2aJHQT
         D+eCvFWlxJjWqTGs04QIHckfcX2wBBamtwjRSUE0zk0M+Itc+NQhvytcoIaBcOLrg72u
         B3x5Xti/7OxqqvoKJEqpsetms8WsmLzg/27w/2uNIz3LgbdXEYEe7u9n/TnMRulGghWA
         3IzFeNffkQL7B7bkZ/WwlgNZmg6e5kl1rqoVm76xMbwttUsceKB4uG67IhkTpj/gz1EE
         Oe+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370861; x=1796975661;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LmCxjfw6rpWBbBdUG69XeiCLE2rIqKATpwAfbne8SxU=;
        b=PJxrW06TWew1y7Y2el6HBCrGQcxjUK1xvUo0e8koHKI3oDfjrfpIfOki6M7MVtYZcx
         V4OP7y3DZxJ2dVXwEQ4ICM810PRE+IKf5/uN5A3/ANVOrxTW/ZGuTt5+9fBZYx3VZLEP
         vEIxPcWsij+lHg25/k9fs/dbHSV/CVbqNH/qQzNhoYhNA1pvU59Y43c/cXG4ZBVoy726
         qYZp9990M3gVwXW+Ujl66CwtZWyHlIHfxOi01bkdXNaM2l9JfkZ7IwFaFe4E7QZIYsMs
         CbK3HbN408q8OpQmY22bKgQDa+7UuX8DYbKJVGDyM9LMCrASnmAS6jL58Jp+/EWVkP32
         7DEw==
X-Forwarded-Encrypted: i=1; AL+hErHYq+jKtr8f57aj2xFHE5Vhx8EC+bSAD5+/hmpk1yq1BX1OBDP72VozMD6OyxsNVDRFHW1i4Prlug==@kvack.org
X-Gm-Message-State: APuU4Z/DeucJJpqOYoRHZS4uvUaV2PcOQyuT+0MiolR34c8tQtOsVttp
	hRqmqFM57JQe4xogz51m++p+zGjWNsJD7fH/ZPG6za8tedj+9H7Tv0s5rXccIEBisi8=
X-Gm-Gg: AZFdTZc/DkG21pk8xU+Cwa+0f6BjKhI/SAyDxaEuSZ6GTXJDW5yg0+FEbKUDe3uXebD
	XDI9BN3M5Tv3mM132H+2hhW+vLtQoPmqUQ+BPnwtC1A0NpA2Mj5HdnXLUXisS5fuGUc1XdXR9LY
	fkZurtWdY0voG1HRkJWz6RRKH8HzYV8iqs0ZBhbxeboCNhXJxyiGjDCm7Jeijarl/ES3jDb37tS
	Anj3c2577+W/nIgHyjkTJoh83EqVjkQl/g6GStP1x94CDdwAunCdMT6+CADFQeckdKoduiJ9xCA
	aIuLT1Pvww6IXYTeWvERKyTwUP1H+N08eJBpEwagnPlLP5KgJ8KnT0309aFd8lYpZ+L9kVj4M6u
	qPPNFTMPioqApKqWDfml3nImInZUHKcdqCP8yE8cQe1KXnSdpFCnj8J1lERG2HuuCyVaitEpkLU
	bAfnv1FpQeQfRLKxkqMgLtj7RW4PqRWWgwq2OWTpcSU9K5LQEl29i+2jo3BIgXNFWkSs1oeJI1t
	v1S6pVn+xUJ30xxzwsN526i0bgbcMUrnlx4BBVfct+Jtz7rnuUjuXyeJAm/f5K8jYLqIF9SEBYu
	n5SdEWztLe7LRhY77ZQb
X-Received: by 2002:a17:907:7b94:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c5249062439mr350753366b.10.1796370860878;
        Thu, 03 Dec 2026 23:54:20 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm774202a12.26.2026.12.03.23.54.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:54:19 -0800 (PST)
Message-ID: <772f3bd2-24de-443d-b0c0-d79d1fcc2b90@suse.com>
Date: Fri, 4 Dec 2026 18:24:11 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] btrfs: don't dereference a missing folio private
 on writeback error
To: listout@listout.xyz, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <quwenruo.btrfs@gmx.com>, Chris Mason <mason@kernel.org>,
 clm@fb.com, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com,
 peterx@redhat.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <20261203133059.2193197-1-listout@listout.xyz>
 <20261204063235.1033893-1-listout@listout.xyz>
 <20261204063235.1033893-2-listout@listout.xyz>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261204063235.1033893-2-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1ppf45ysrp9s5qztoumj4kecj9ir6zt8
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 7B574120005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796370862-458986
X-HE-Meta: U2FsdGVkX1/KD4h+pFDgPFJanDHC5VKfkt9k27LmXzBBjKX9+EPr0sCesjyP0nbtWfGj48SwEjwdnGkAl1CVIxpe+DL8Ew0PT8SNgQT0T0iKDRMHc6O1PpISE1EF7bQvhBqnR/TsghLK+wSujnnIu1mblbzzh6OrJE29FpQAlOpGpMS2JK4X28Zy0Vudmree9NJWYQh1fsMYj2p1aYr+p1vqHsLUoX2vmK705epmQbVrx/TnG9dz4srZuLY7DkWlrL8ixutx0/nm70ddr9M8P1dpmRqbsq0PeZDQ1dh3LBcsEUjA80ZW4SYb7MnUij/oNxM1RGV2T3UA7DHquSivaaSR73JWX7eTtg18Y5EHPsGJ1tDxny27dvrHZ4VWFBxeEItBZYj/sgmGwjAyD3vFdeAMPXhyHw/vs2RlpuzZ83QA10xmp3L63RS7zTv4e/L7C/wfAgSfXOU/Qldetm4/wGsj+YCmZJEpG6zHujTkqkAAVRMNPUJtrqcvzFRY3Ge/sRqCwNSL1FB2kDXTGu4ZqrrUUeQjh1+W/xRuHg9lobdiO7r/tAq4EXy9GQQHwZdXQIcEK3gSbsIwD8yfK1+7shUzaQJCJtR3ibv0t+0CJKKxaQ494SCeIL/UzGEsu6PcL9RM3fvG7d2YliG2n+trjgczHW5eCp7uBZ3Zoj4bd/y+9W8oQtjGufSSBIYdqVIheQwyPSb0tALryhLJ8+sa/DNBnGCDDH+HqBTPyvxHzDgr0qTH/13Bt+KfMcZsm+KJLZGKe4ajt0V1DnmphkUaRESD5LN8swTp/S27MS3s7e2xtevTYAZMJhk2O3y0NLtnO3MrGM+FkcZeX4DtRZEOFKwNKsCXcwXe6B3pjW7w4OpSPnDPIVifwX6XZMZMLcjZ4A4gEYYAqU6QiEnPYUlPixEYXWC84bz+XvZp6fEGgDff9sbRrpXyJECU/EDf1TYnDOsZFeaFPI+XNZbrCQp
 LG9dkhOl
 Cn83HHeHtznwx+IRXZnlWp9bRmPVw8sApFP5NrDAiA3FfwTcoMzXlBwQ1J/qZJE6KDGkatJ9XjeyI3/TofbLpVJrnjj6UaDZ0PhLDBcPchuc9PbKzr2ZIIKjW+Z2ic6Yir4abmF1sOn4yX47VkRclazcKy3MntaXfHvblvWGMbNQKaFpP3lPaAS0otuC46kkRlaluRp2rkNqhPx446nCwZ/RMLWV9YY/zvI3r1BP+ozNT0bIgRmb5m44UjO+EFC5a2MobsZ5EpyLwtjzAjCWieMcE/EVPpWfuoY6OY7BSFZB6i/hO8DCBmsqw1IQg7gyS7z9jLDHCOPgQ5hhiIuiMR1OiiXzR3RMs/dMj+zhHK+EqZWr1XYJrrjdkagrLyXMsjQqqK4ExWcB0Qi7vPjVhH4nMDLYaFZoJ3V4aZbxS1oEvc+hT9zpudZ85APTwj5f5m5MDRyfwXuyfYN3Yo3j/Wv7+mSM5RHsDKmisw5w/K3DEkEsgMS3D7nAZH4+uverAChn6nKe1eH2EUjV8hi+gEoh+5Wwn3+pONvWKspUQMQyy7E9V6aCWLGM989r768BSkVbux/uMZGwhzAVlXaZYJ1D4z1KYOTBI9RgL9aPLI2aIL8Hz4L7GZuy32aJePDV1Rvqqc+kZTvnY2dvlrxlPGLagv9E/sjAuc1BJeKAvUVw8Hx6dv+XYWVOjOwtpbdgQpCvjpKQOLwv1RlmSpcDKD4UeEnQiScGAUXUDIigFrdfD3gOeu1s6Ir+eDmvtxj6Vtg+xxIvC9t6kvoF7blj/hpTVS8Qih1FX+KdlK7+mhpyIQbOtLjH6dJHcfelf74VQ8Kwv2Bgqk0HOK1AZzpucBDLvWg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



在 2026/12/4 17:02, listout@listout.xyz 写道:
> From: Brahmajit Das <bdas@suse.de>
> 
> extent_writepage() rejects a dirty folio without folio::private with
> -EUCLEAN, then jumps to the common exit path, which calls
> btrfs_folio_end_lock_bitmap().  For the bs < folio size case, that
> function dereferences the folio private:
> 
>    btrfs_folio_end_lock_bitmap()
>      bfs = folio_get_private(folio);	/* NULL */
>      ...
>      if (atomic_read(&bfs->nr_locked) == 0)	/* NULL dereference */
> 
> so the error path meant to catch such a folio crashes instead.
> 
> No subpage lock can be held on a folio without private, so just set the
> mapping error and unlock the folio directly.
> 
> Note: this was only build tested.
> 
> This patch was written with the help of an AI coding assistant (Claude).

Again, the last 2 paragraphs will be drop at merge time.

> 
> Fixes: 7ca3e84980ef ("btrfs: reject out-of-band dirty folios during writeback")
> Signed-off-by: Brahmajit Das <bdas@suse.de>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/extent_io.c | 11 +++++++++--
>   1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c646..9dded5c670de 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -2070,8 +2070,15 @@ static int extent_writepage(struct folio *folio, struct btrfs_bio_ctrl *bio_ctrl
>   	"root %lld ino %llu folio %llu is marked dirty without notifying the fs",
>   			     btrfs_root_id(inode->root),
>   			     btrfs_ino(inode), folio_pos(folio));
> -		ret = -EUCLEAN;
> -		goto done;
> +		/*
> +		 * Don't go through btrfs_folio_end_lock_bitmap(), which
> +		 * dereferences the missing folio private for the
> +		 * bs < folio size case.  No subpage lock can be held on a
> +		 * folio without private, so a plain unlock is enough.
> +		 */
> +		mapping_set_error(folio->mapping, -EUCLEAN);
> +		folio_unlock(folio);
> +		return -EUCLEAN;
>   	}
>   
>   	ret = set_folio_extent_mapped(folio);


