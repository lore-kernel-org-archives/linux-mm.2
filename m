Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F18E606A33A
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cN8ZxmVn
Received: by kanga.kvack.org (Postfix)
	id C02966B05BC; Fri,  4 Dec 2026 02:52:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B8C0A6B05BD; Fri,  4 Dec 2026 02:52:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2CE56B05BE; Fri,  4 Dec 2026 02:52:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 780F66B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:52:34 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 16018A02AF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:34 +0000 (UTC)
X-FDA: 85505533428.04.2361191
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	by imf17.hostedemail.com (Postfix) with ESMTP id ABA9C40008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:31 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=cN8ZxmVn;
	spf=pass (imf17.hostedemail.com: domain of wqu@suse.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=wqu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370752;
	b=OeIe/jLJLHtQDw7xjbMTv+ah0k4Aa10k4qo1YlKvHnU81D2F5xRDlAKMLPjQeFBoGDL4HA
	z57rtvL9Beu5SLG/mW1Jebi+66tHQPWCmP7luNjMDs6vmgxoZffB06sXRcMhuji/luPfUO
	A4Qz4PFp+b2YYCeF1ywNWVErEJ1ZyUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ehy7mTLbG9WKuJA2ZlSGnhfyEjqBEJlo9TV6GoA6usw=;
	b=WCpXeUiJT3SLSqtQ8OTSMgeJHvzT1BL9giWa539Pu79MJPdG0jCZOS2L60VF7zCLB3VDlU
	XWr3K1KxgYD9yqdyK8edLqFn271Td3IKDFBhAJs4QnIg56qN0WeWaezbzpOOew4iZx1Von
	qR2DDykjCnxmZ5HO5nLJt/R0cOm5kMs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b=cN8ZxmVn;
	spf=pass (imf17.hostedemail.com: domain of wqu@suse.com designates 209.85.208.47 as permitted sender) smtp.mailfrom=wqu@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso673543a12.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 23:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796370750; x=1796975550; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ehy7mTLbG9WKuJA2ZlSGnhfyEjqBEJlo9TV6GoA6usw=;
        b=cN8ZxmVnlidGXHFqIf1FQ5iPpw1YPTHhylXXjRBrNd1waen20SZZjVk8vUUmwQyjHA
         jYrebuTJ/iWjglfhSJ7XyKKM8VawTQxLzNL7gLeCa+jH96O6wcok6fpq4FuOu3DsCIqb
         G60meim7+/3u5i/S7xk1TEdj9tAwOQ+6fGRnny1SM3t58RVi3ALZ6Gp8ua8lNXVjBtce
         1I29IuECCYdtSjBjhJqX95q+NeFFYlMUID/esg/y7NI8YC9GOMmsed1zb3evyaeYrNl6
         UGRl47vA9uh8GLhDBzz6870ezhdsTKG4hwSg/iJW57wu1dfYEP860gGBXB6a3cdkrufy
         LNgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370750; x=1796975550;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ehy7mTLbG9WKuJA2ZlSGnhfyEjqBEJlo9TV6GoA6usw=;
        b=lwFcdr7X7ZCIo2IY3z6/eIoGqBdgSuubDK6MJLioRFqDlwSg1YfHTQUrKMoU+qrfNl
         /UgUZXHeTiFhsJNnLQNqAyZiiwvP93EoG/hLxzC/tdL64t4v7D3G8Fw/McZKFJa2lqXq
         YBVmdPHZKBliAfjz58Etv2Kv8s+fx5X5o/J3bN7gxd9UAJ6L9rgVfyTi4kXPKjiBFUTI
         LbNp9zUKvH3wDQCzTGSMxGvs1uK797JXxD+k2dNlwtuGcQf+6h7XpQV6Gjwy006nFLf6
         GcsfFYVNo0LZ6q/5QUa1fJLSirciO4kX+l3iurmqFQvB8+0XghVDaloIkc786xd12e2m
         s7Jg==
X-Forwarded-Encrypted: i=1; AL+hErHqB9lRRvJizYljUSjXXOQoP8cp6fudDJfIrnewJ+gGnGzTJkicdLeawqnCyUVctYXaoMlpr+wb7Q==@kvack.org
X-Gm-Message-State: APuU4Z8FPp0DRNYf/ZsgIeW2JNxbKRfwpZin6tmGUto8j27K9bBm+FNM
	V93+MSwS9BSPWUYmvTXsqAErj4065ePbQG8iAErjUqE2GZP06y8OhmMAZSDxTINthmg=
X-Gm-Gg: AZFdTZd4PxKHnyYueNQHl3/Udxj0rx6J06p75hTNfdvfCMoFBau4UMRpGnKWAS4dLqb
	QzG4wQCJifDx7cSSWea+vy/akAl+/hbQtgJa24KQj+mbBNj6KjYCx5VsXNLxZQutrdex1Gxhb7P
	HrCEzvX219vyfX4aBPO79dy3eElcq0BsUeHFD3t1wJC7UEXQZSHymSVwKtDXp+Pml0FzYPLrQo8
	0ON7em2n6hirAmX2X/4kx8Zrprha3kEi5SJkrBey+Bt8d/p9jF+yKANipw91VlhsRg947CZVwJx
	uoj5UEdNN3Ik/LkZLNhM1nyBLfCqTpyYVDQmyuIgU3nzJe0W0/K8sXVNNuAgyTmUhD4VDWOmAVY
	H0pcF/LO3Ye7bzLS0Z8tIk8zVCw0MeG48taA3ajCToV5LghrDBBFKAuBvlSwvf2TcGO5dUbcey5
	cHrSVxpEgbFu+61qAIYChUOim29ItqTYR+l7x6gTSLN8Vp6VDo3VOjPdwIjkusjyLhvb/4kU0iZ
	Y5IVHyjCsIuM1ogQOS03OT5SRVaLv3+nHQSdzGre1PBtyTTXtnxKzuTe3Ngh2FXDySDs5O5Sa4L
	1AnDwmdPbbVCz4buJU6q
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id 4fb4d7f45d1cf-6bcc1d221d4mr763522a12.38.1796370750056;
        Thu, 03 Dec 2026 23:52:30 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc55a47sm2568154a91.13.2026.12.03.23.52.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:52:29 -0800 (PST)
Message-ID: <f86f4c2f-74ce-477b-a68e-376350b4c444@suse.com>
Date: Fri, 4 Dec 2026 18:22:20 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] btrfs: re-attach folio private when a released
 folio gets dirtied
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
 <20261204063235.1033893-3-listout@listout.xyz>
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
In-Reply-To: <20261204063235.1033893-3-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ABA9C40008
X-Rspam-User:
X-Stat-Signature: gt9rxkdcmw33zwqr5p1j3jg6jqebss6a
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796370751-992184
X-HE-Meta: U2FsdGVkX18JvhOMsPHpkyB8p/oLqqUuBQQ5vcAqj2t3+dO3s9TWhi5JA62JCJPxy+gJ0MgOQ142ZF9oXOwzjJD5SsmedH520bd/DGB/mM61qY72PCb4Mxh7tSLg8QW4ill9UHUjWKo3zfGqMHGkuPACnodroZwBDU9Z3+B4VjLJWfidJpNtJK8FuN4ujgu7eJo72vGq4idADec4Xq7GDD3PcOuIIY/4TANhYxkTAAImBDRcPmjkIzgUfRJ6cerZJG8Nq1GRT6XOU+rwgF0aKEdTmLuis2w9oKSoYoo8P21wLzeDbH0sLCNi6p0bq/+PxPEC2McuvwO7CvQpwS4TEAtyij3FOoTdhWTOg4CYO6dWmNRamvWtfC+hnVpWIESLr+65fN0b0vL3Sr790p+xD4OTcU5JnmJyFe3NktIRFVd7Lsp+D+ucR97fe6YwMHBb6ZXl3SAMCU3SCJRkCApDPKd6ptUnn0t5DGOJobg9mRcPvtIYJKRPjvvhKctZ8Y87GxiKIvWR7os26Nyf/zLZ3uarARwQYu3daQvkWDdsNwQraP91kFymGRFCz+e/i4fzj8X0dcR6H5VBnw9WWcQwi3edllSKTCeVcEXHpFjMMWLfnT0aBTs+/zHCe2xdMXHbh89Ff9LRh5/aMN7jzSRl0EVFauagTOW14sDGW6QyWPiZLhR+qqFlht5svznkYWCDa5+DjMbn8u+mcwK9fRxnPvtNiRHUoqMXk0KhOP7jp5XFwsJ5QvK/dr1zamqspTgeiJ6N3LMIuPpUWRM6it80X9HZt7gwkeDgXu6a56BuaiYA+f84ccr108dhUfUVIwVigfkicy7vwXhR/nQOeyoGzrPF20HOavrhU+gAv41jSfbbLyxZLhcEHvFNUIbPBU9NfeDSyTHB7igz+uzbn5D/SvzBJByUOhW9hrEs9IznrRQJVW8CO31rcd5TiBC9NN7u6oI9j3pFduztT3+oaGo
 Qj4z2dfg
 IRXpK0x5y0R7tVW+2jUFxUm3iAi+zNBXOQu6nQBMwstutGZ6YKT5VRhluegfPXnWUkoNxUD+ZWLel31Yy/c00GZbisjn1GloKg8dmZX+vC6ma0vb2c0dFbCmYCv3zXRgmrw+8JVhySHojeAD2cMvXY+JLEJS1UifKVf2hK+qWrDrXdE1gneKig6kH+PGkeQ7LhG3xc87tnv5I/FxonQ3hG9ToiwGmdMdGpQoJtwIcNaCT91YgSJfHhWAanv0nsbIEw7myc+QdlPUhvsG0MmITRUzEAwbWZGLxfdPST6sZ/UwClF4ufZPDad4qtgdcR4tr7zgS26p8HlsPk/64vT0It8GXDepmZgodZ9k39lgAPXSQvrssdInQN/0U3gjx5KKRLG5L9BDiJ/QCXvcnoT03Gu5d2P/V+cwNi9Vhi2NYY1pLsGjyUNwtlPChMcsFmeUAwPKaYNO0MlnosVkqCDNETEy3P0i6c8NM+ZaDnwb3cqmt4xn2cFRVfrZvkb0z+HPSC7baCc7iFO771HsTyJ64Cnzso+djsesNEFU2CXKxonLojD+XZJx3h5CVPOG6ku2MROro5nmjQemVaXXuY7jV/EQ8EABKhow4AR3gKxBwYutojpfxk9vSYa0Ec5W6XsevgkLUWebiwiXXWqPVdYN333xgbKFcZ8viDHHli8LGhRRUoczrEwac/nsGVRzMjZaBCkSOoBLWxaye5KXgMJXjnzZWdtAlDVS8yAYbQ0s9nkei84dbq0X6NLevyDqOObN2MY0nyMwnfKqD3gtNrRR2cXgZ2MZcKs9xN4bPZN6obdvtUByCZr+jQzBTcxh/pybv8O3Vxr6/p1E5qO9Qzvq/9CfwAU8DzEYLxZZwgfVMLDkCkdRdV0nLQ1Af6FiTbVWhBbOkqy6ICKxXTOk7xmsvuwzPdPOwr6zKmQRFsv9tj4egupYxGOHJI+cu0l7aMCw6Va03VEj+sh7BujKoMUeCEizCnzAM
 yZGPNjZL
 bcWmaRkOb5U=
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
> syzbot reported an assertion failure in wait_subpage_spinlock():
> 
>    assertion failed: folio_test_private(folio) && folio_get_private(folio),
>    in fs/btrfs/inode.c:7616
>    kernel BUG at fs/btrfs/inode.c:7616!
>    Call Trace:
>     btrfs_invalidate_folio+0x26e/0xc50
>     extent_writepage fs/btrfs/extent_io.c:2058 [inline]
>     extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
>     btrfs_writepages+0x129f/0x28c0
>     do_writepages+0x338/0x560
>     filemap_fdatawrite_range+0x1ef/0x2f0
>     btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
>     btrfs_page_mkwrite+0x856/0x1a40
>     ...
>     __gup_longterm_locked+0x1032/0x15c0
>     ...
>     blkdev_direct_IO+0x121d/0x17b0
>     aio_read+0x33a/0x4d0
> 
> The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
> file, while the same file is being truncated.
> 
> A dirty folio of a btrfs data inode is expected to have folio::private,
> but a folio can lose it while it stays in the page cache and is pinned
> by an in-flight O_DIRECT read, e.g.:
> 
>    truncate_inode_partial_folio()
>      folio_invalidate(folio, offset, length)
>        btrfs_invalidate_folio()
>          btrfs_release_folio()          /* folio is clean */
>            __btrfs_release_folio()
>              clear_folio_extent_mapped()
>      folio_split_or_unmap()
>        folio_split()                    /* fails, the folio is pinned */
> 
> or from any failed large folio split, as __folio_freeze_split_file()
> calls filemap_release_folio() before folio_ref_freeze().
> 
> When the read completes, the folio is re-dirtied without notifying the
> fs:
> 
>    bio_release_pages()
>      folio_mark_dirty_lock()
>        btrfs_data_dirty_folio()
>          filemap_dirty_folio()
> 
> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
> touch any btrfs state, and the next writeback calls folio_invalidate()
> on a folio without private, triggering the above ASSERT() in the
> bs < folio size case.  If the folio straddles EOF,
> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
> instead.
> 
> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
> if it is missing, the same way iomap_dirty_folio() allocates its
> per-folio state, with GFP_NOFS | __GFP_NOFAIL.  This is safe because a
> folio only loses its private while it is clean, and a clean folio has
> no writable PTEs, so the atomic callers of ->dirty_folio() that hold
> the PTE lock never see such a folio.  The bio path above dirties folios
> from process context, as bio_check_pages_dirty() defers to a workqueue.
> 
> The folio was only released, not invalidated, so it can still be
> uptodate.  The new folio state starts with an empty uptodate bitmap, so
> sync it with the folio flag there.
> 
> Note: syzbot has no reproducer for this issue.  The fix was only build
> tested, the race has not been reproduced locally.
> 
> This patch was written with the help of an AI coding assistant (Claude),
> from the syzbot report, console log and review feedback.

The last two paragraphs look unnecessary to me, and upstream no longer 
require LLM disclosure.

LLM is almost unavoidable these days, but as long as the LLM and you can 
explain the bug and fix well, I think it's fine.

I can remove the paragraphs at merge time, and since it looks good to me 
now:

Reviewed-by: Qu Wenruo <wqu@suse.com>

But I'll wait for more feedback, as I'm not an expert on MM, although I 
trust iomap as the example to follow, feedback from MM people are always 
appreciated.

Thanks,
Qu

> 
> Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=d6f123d4060990f0f3ff
> Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")
> Signed-off-by: Brahmajit Das <bdas@suse.de>
> ---
> 
> Notes:
>      v4:
>      - Allocate with GFP_NOFS | __GFP_NOFAIL like iomap_dirty_folio(), and
>        drop the GFP_NOWAIT failure handling and the extent_writepage()
>        fallback (Qu)
>      - Sync the uptodate bitmap in btrfs_data_dirty_folio() instead of in
>        btrfs_attach_folio_state(), dropping v3 patch 2 (Qu)
>      - v3: https://lore.kernel.org/linux-btrfs/20261203133059.2193197-1-listout@listout.xyz/
>      
>      v3:
>      - Split into a series (Sashiko AI review)
>      - v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-listout@listout.xyz/
>      
>      v2:
>      - Re-attach the folio private in btrfs_data_dirty_folio() (Qu)
>      - v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-listout@listout.xyz/
> 
>   fs/btrfs/extent_io.c | 13 ++++++++++---
>   fs/btrfs/extent_io.h |  1 +
>   fs/btrfs/inode.c     | 23 +++++++++++++++++++++++
>   fs/btrfs/subpage.c   |  5 +++--
>   fs/btrfs/subpage.h   |  3 ++-
>   5 files changed, 39 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 9dded5c670de..9fc36215febf 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -923,11 +923,12 @@ static int attach_extent_buffer_folio(struct extent_buffer *eb,
>   		folio_attach_private(folio, prealloc);
>   	else
>   		/* Do new allocation to attach subpage */
> -		ret = btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADATA);
> +		ret = btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADATA,
> +					       GFP_NOFS);
>   	return ret;
>   }
>   
> -int set_folio_extent_mapped(struct folio *folio)
> +int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp)
>   {
>   	struct btrfs_fs_info *fs_info;
>   
> @@ -939,12 +940,18 @@ int set_folio_extent_mapped(struct folio *folio)
>   	fs_info = folio_to_fs_info(folio);
>   
>   	if (btrfs_is_subpage(fs_info, folio))
> -		return btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_DATA);
> +		return btrfs_attach_folio_state(fs_info, folio,
> +						BTRFS_SUBPAGE_DATA, gfp);
>   
>   	folio_attach_private(folio, (void *)EXTENT_FOLIO_PRIVATE);
>   	return 0;
>   }
>   
> +int set_folio_extent_mapped(struct folio *folio)
> +{
> +	return set_folio_extent_mapped_gfp(folio, GFP_NOFS);
> +}
> +
>   void clear_folio_extent_mapped(struct folio *folio)
>   {
>   	struct btrfs_fs_info *fs_info;
> diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
> index c55b37cb24b7..1da7606efaad 100644
> --- a/fs/btrfs/extent_io.h
> +++ b/fs/btrfs/extent_io.h
> @@ -285,6 +285,7 @@ int btrfs_writepages(struct address_space *mapping, struct writeback_control *wb
>   int btree_writepages(struct address_space *mapping, struct writeback_control *wbc);
>   void btrfs_btree_wait_writeback_range(struct btrfs_fs_info *fs_info, u64 start, u64 end);
>   void btrfs_readahead(struct readahead_control *rac);
> +int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp);
>   int set_folio_extent_mapped(struct folio *folio);
>   void clear_folio_extent_mapped(struct folio *folio);
>   
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d0..5d598d143880 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -10739,6 +10739,29 @@ static bool btrfs_data_dirty_folio(struct address_space *mapping,
>   				    round_up(i_size_read(&inode->vfs_inode),
>   					     fs_info->sectorsize));
>   
> +	/*
> +	 * The folio may have lost its private while it stayed in the page
> +	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
> +	 * from a failed large folio split, while it was pinned by GUP.  When
> +	 * the pin is released, the folio is dirtied through here, so
> +	 * re-attach the private, as every dirty folio is expected to have it.
> +	 *
> +	 * Like iomap_dirty_folio(), use __GFP_NOFAIL.  A folio can only lose
> +	 * its private while it is clean, and a clean folio has no writable
> +	 * PTEs, so we are never called here for such a folio from the atomic
> +	 * callers that hold the PTE lock.
> +	 *
> +	 * The folio was only released, not invalidated, so it can still be
> +	 * uptodate.  The new folio state starts with an empty uptodate
> +	 * bitmap, so sync it with the folio flag.
> +	 */
> +	if (unlikely(!folio_test_private(folio))) {
> +		set_folio_extent_mapped_gfp(folio, GFP_NOFS | __GFP_NOFAIL);
> +		if (folio_test_uptodate(folio))
> +			btrfs_folio_set_uptodate(fs_info, folio, page_start,
> +						 folio_size(folio));
> +	}
> +
>   	if (range_end > page_start)
>   		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
>   					    range_end - page_start);
> diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
> index ebf18efe1ea3..c779bf4771b9 100644
> --- a/fs/btrfs/subpage.c
> +++ b/fs/btrfs/subpage.c
> @@ -36,7 +36,8 @@
>    */
>   
>   int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
> -			     struct folio *folio, enum btrfs_folio_type type)
> +			     struct folio *folio, enum btrfs_folio_type type,
> +			     gfp_t gfp)
>   {
>   	struct btrfs_folio_state *bfs;
>   
> @@ -59,7 +60,7 @@ int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
>   	if (type == BTRFS_SUBPAGE_DATA && !btrfs_is_subpage(fs_info, folio))
>   		return 0;
>   
> -	bfs = btrfs_alloc_folio_state(fs_info, folio_size(folio), type, GFP_NOFS);
> +	bfs = btrfs_alloc_folio_state(fs_info, folio_size(folio), type, gfp);
>   	if (IS_ERR(bfs))
>   		return PTR_ERR(bfs);
>   
> diff --git a/fs/btrfs/subpage.h b/fs/btrfs/subpage.h
> index 9b106a73d682..83e758af4e4e 100644
> --- a/fs/btrfs/subpage.h
> +++ b/fs/btrfs/subpage.h
> @@ -104,7 +104,8 @@ static inline bool btrfs_is_subpage(const struct btrfs_fs_info *fs_info,
>   }
>   
>   int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
> -			     struct folio *folio, enum btrfs_folio_type type);
> +			     struct folio *folio, enum btrfs_folio_type type,
> +			     gfp_t gfp);
>   void btrfs_detach_folio_state(const struct btrfs_fs_info *fs_info, struct folio *folio,
>   			      enum btrfs_folio_type type);
>   


