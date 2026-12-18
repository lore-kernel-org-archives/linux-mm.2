Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 944B8606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 10:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=r8r3L6Gd
Received: by kanga.kvack.org (Postfix)
	id 55C4F6B05C5; Fri, 18 Dec 2026 05:09:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 50C856B05C6; Fri, 18 Dec 2026 05:09:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3D5A66B05C7; Fri, 18 Dec 2026 05:09:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1750B6B05C5
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 05:09:00 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 64B45A8338
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:08:59 +0000 (UTC)
X-FDA: 85556680398.06.EF7E4C0
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	by imf02.hostedemail.com (Postfix) with ESMTP id 52CFA8000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:08:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=r8r3L6Gd;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf02.hostedemail.com: domain of vikash.k5@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=vikash.k5@samsung.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797588537;
	b=tQrzNdnVnIV+Vb4GON3p77Cb3M7+pm5NQnoVEfbbNM6OSdzA6FQs1TIsTk+QAPG2gEsik9
	hSkchw/n7t+gkqxv+2px70KsoQKo5UNNVlADAQNGiPs0syt+9D+tlWPi25pbT6ok8KoUiP
	Aq6J6/jxv8XjmN3w76oY10umGBISVOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797588537;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GTQ+QRx6M+BNGJrFOv/kFZhEbDLvDcsSKjTjxMOk89Q=;
	b=swk1mRq+/+xf/xsnzTZCZOdbCTtpMYvsnyKZkMfDhAnFUj+HxfhLfUcCck8fPfJIHySxW4
	SdNK8FI+iL2iX7w/2gYIqF2gGRCorBK3Kb5M1RQyviyD/VoAkiZ6k4yztLuDWDfzSPZENO
	VjxNDT4d9tp/bgskrH+z8PM7/e3X1GY=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=samsung.com header.s=mail20170921 header.b=r8r3L6Gd;
	dmarc=pass (policy=none) header.from=samsung.com;
	spf=pass (imf02.hostedemail.com: domain of vikash.k5@samsung.com designates 203.254.224.34 as permitted sender) smtp.mailfrom=vikash.k5@samsung.com
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261218100853epoutp04a1a02942c3dad4872faa736d2723a6e7~yUT9CXbyF2689526895epoutp04k
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:08:53 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261218100853epoutp04a1a02942c3dad4872faa736d2723a6e7~yUT9CXbyF2689526895epoutp04k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797588533;
	bh=GTQ+QRx6M+BNGJrFOv/kFZhEbDLvDcsSKjTjxMOk89Q=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=r8r3L6GdafuMKJTNzp1PoOo6oB+q295I/Zi4Ae+Q8YETbSx7gj1iBng0A8EPDc5cF
	 gyMwmh2y9kX7ORBv7EgaxLCZrOMcoUI5OW/KGI0eEMBJUa6UgPLrKEm1NGAHlOec/S
	 JxzzinDrfaHXd+rH9AJf3etu1aO+/zgOfrIIHQqI=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261218100853epcas5p1742138c34d8737f2157e5fc4f82ba456~yUT8qAui80040300403epcas5p1S;
	Fri, 18 Dec 2026 10:08:53 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.94]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jrNfC6fK1z6B9m7; Fri, 18 Dec
	2026 10:08:51 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261218100626epcas5p19f9511d32326b89f56b008bb06e34bb3~yURz7Fkiw3247932479epcas5p1G;
	Fri, 18 Dec 2026 10:06:26 +0000 (GMT)
Received: from unvme-SYS-221H-TN24R (unknown [107.99.40.127]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261218100624epsmtip18c666d8654606be5ee0dee0c99407ee1~yURyV_gPi0496804968epsmtip1A;
	Fri, 18 Dec 2026 10:06:24 +0000 (GMT)
Date: Fri, 18 Dec 2026 15:37:55 +0530
From: Vikash Kumar <vikash.k5@samsung.com>
To: Jin Jo <jinjooo0321@gmail.com>
Cc: Arun George <arun.george@samsung.com>, linux-cxl@vger.kernel.org,
	linux-mm@kvack.org, gourry@gourry.net, jic23@kernel.org, dave@stgolabs.net,
	david@kernel.org, ljs@kernel.org, arungeorge05@gmail.com,
	vickey.nitt@gmail.com, gost.dev@samsung.com
Subject: Re: [RFC PATCH 10/14] mm: write-fence anon demotion onto private
 nodes
Message-ID: <20261218100755.sknfuciwfuvrghmq@unvme-SYS-221H-TN24R>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
X-CMS-MailID: 20261218100626epcas5p19f9511d32326b89f56b008bb06e34bb3
X-Msg-Generator: CA
Content-Type: multipart/mixed;
	boundary="----LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8
References: <CGME20261217100705epcas5p140501981260d8c89c6fce9f17dfc7ed8@epcas5p1.samsung.com>
	<20261217175353.3734845-1-arun.george@samsung.com>
	<20261217175353.3734845-11-arun.george@samsung.com>
	<CAJBmuSiUWWi3CNruPijMEVLPK-x4GaxM8=hB3Do0LWYbxZ2AAQ@mail.gmail.com>
X-Stat-Signature: j4i3j8s979c7tojix5znt8n6orip67a1
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 52CFA8000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797588536-807657
X-HE-Meta: U2FsdGVkX1/sTziNpI4WKFrnwZmxZUreKHmDRZNgtAgdMLLefMxIcxu+gTKKJrDtKZvLZ4v24PvixhWmD0dbiUZO4udt9rAp6rIHrrodkzGN5ZdbI+LGGZfghXw3QSw78HIFvPYGznhMGgFCdRuA2UGUiP+hEj7fwPX4FbEaI00rK4zcVausw2Txb67G3FgfC65Tt0RFtI4PB0IZLc3VJMHu4cMY/WTsYUy86oyFtE24FlOO9zjt+QCEaiQWVCLjtfS81NAFuMn20NcvNm8uYqAOPXJI6YJcLdtymwa4dKCioNWHwSdQwAZfTUxNaSUbySmfA53PGOEpXb+GVgorAdOhpvenQryXl/QCp+AxGDcowLNTKvaXIighDtAtEETT0x5Ia/yE/R9zY1h+q6P0gs+xlcdJbq+zR0x54BlCsywHDCDWv6RN2nMICzhXUhzxP+6RBFsqFCCjkKqHhUQAu1APJetNgEVTDtetpjZvUvm+EV6VVSfCmVp1MikGQfd1IwRtRetdsBgWiQLKcTRPg2hfc3ktL5J6KAyCBIOKivbh1DuqzvxrtQidbVl2vfEfehQ081a/ks44jeHp015vuWc4HggKrfD5W1kjMYD/0lhpJqht8HEx4kgxDEq6mf6NX4STJkUgMZ8/y8bKIm5cldBW/rbvTRel7GD5twzpCXt1S+8JuhllHEroLienj0MX85Lmd46Z0kuTLzyMhuUIgHlUpmmEvEgLmtsdKRhoEQffvwjNo8LhM5NZTj9iY5gHOZu38soJuSsJ5dPkewbRQ18EluNFe+Y329jApthU8funCzsl5Oe694pGTiE4znDsgChnC+TKXih7n09tdPc9iblHltPXay9A2ee2UxFbqg8n40oaHGVLohPbRBPSNmp1Z0RtZ9+5gKaRedWFx5bT76/MUu3uM583bo1KBXbjmuir0psTed0AmRwyRI52y2iAsvrxXTule/SA4iYbiEj
 QsnohP6I
 o/UDLxdqBlfozdc5gMam0wRvY/mRX8E4qwSngqKL/6BpzVNYxyj3lv86HUfOxVM/9I7Yqxn3FRj67J+QJpcLpdbcz/FUoYkSd628k9UJccXkCq2hguqSg1alcSEajrKofOvALl0S5iN0BDi26dRVLyysbHWS2eIb3zL8JwcOEkREdxBQjX6bHEXtOO321NdaGO0CKmWGGScIWhpVVHUpNRetNBO5yDKPeVL/vb9ekevLC6UygJ5yNBrFZKFavm+sndpY0m1hjg86QrtSKb5+Ov94pdTfXyOlozvpCYCy4CDvQrUf/b6GYQgM1KmG1/0rYSJuaj/zrcwEh3XnhycYERVG1Eag390YynORmfOlFHNTNFk93RVtdrpIE/TjuwOJk0Aq+2FrJOYkuh4dzpMrG3r6tYl/osV+sfg+0r5WoBfugCETJ0fItb9gn9FC+Zqarau3v1JU0cyAb8eYNmyDZPoFu68yBmG5LrsfcY3GM64BKK5674Tq769z27RKErqSgZV1cvappHUABIhzbo4wvUdBNqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_
Content-Type: text/plain; charset="utf-8"; format="flowed"
Content-Disposition: inline

On 18/12/26 03:37AM, Jin Jo wrote:
>Hi Arun,
>
>> +     if (!node_placement_check(folio_nid(newfolio), folio))
>> +             return -EBUSY;
>
>In __migrate_folio(), folio_mc_copy() is called before
>__folio_migrate_mapping(), so we may end up copying a folio
>only to reject it here.
>
>Would it make sense to filter out folios that would be
>rejected by node_placement_check() before calling
>migrate_pages() in demote_folio_list_private() introduced
>in patch 04/14, while retaining this check at migration
>commit?
>
>Thanks,
>Jin Jo

Hi Jin Jo,

Thanks for catching this. With a write-fenced private target, file
and large anon folios pay the unmap and copy at the commit point.
We can filter them out up front with the same predicate. Will fix
in the next version.

Thanks,
Vikash


------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_
Content-Type: text/plain; charset="utf-8"


------LnDUerbG9Deq.DsHHjcvkJZZ9wSnxHvf158fyjWHY96YOyEs=_6853f_--

