Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C61F606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i4KLnOsh
Received: by kanga.kvack.org (Postfix)
	id 00F9A6B05B4; Wed,  9 Dec 2026 03:09:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F28E36B05B5; Wed,  9 Dec 2026 03:09:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E661F6B05B6; Wed,  9 Dec 2026 03:09:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E70A6B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:09:56 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E79818033C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:09:55 +0000 (UTC)
X-FDA: 85523721150.15.A033647
Received: from mta1.migadu.com (out-112.mta1.migadu.com [95.215.58.112])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9343C12000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:09:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=i4KLnOsh;
	spf=pass (imf29.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.112 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803794;
	b=1oeaD5fC1fcpG8T0I73kess5eoRdm61usgDj+3kVnGsW0bLmJbY8bdcHqZ1ksIKxdITsDy
	BaoNfztlKAdEkMKd5CA3geKeTKd2WgGFBUKsxjeSegBUjHN+9hynLclMh13Ah/DY4/T7c/
	yDhk3R9lQVyCL7PQUUZ3WNJ/ayzTCdk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Ybb27pkh8gLjMG5oMfQosYq9v/q/q3iXSNXWNvKWtY=;
	b=7V1CQuLPX42+5gTXkTZ45kNzyKAyU04/gfmyuWmfUcXoNeOdKU1FpOigQiYs/4hH96cB2i
	G2JLgG7iTgL4okT8yswMlNdVITsDYJLrUWKOoPwlLivZz38CCsOmjJ6lfUxG5Q3YfnZZQY
	GxFTTJdfvwJ3UTn5IYoqM6cuiey0Dt0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=i4KLnOsh;
	spf=pass (imf29.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.112 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=g7VMCdFg1/eJi3ID7NIqDmO0juCFFd11iDLasFTy/b4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796803791; v=1; x=1797408591;
 b=i4KLnOsh4/MzfJGf8EHXvNf5N5elkvBvfssfRQicF9zw2YFK/ZzpAuo5tnHfXl1+fc6ip8uC
 h9u8emAq1M06XhWulzLVqnVdk7dGn6EVCVwbmF7S42uZW7LIWoPgdM9u/yx6JCvKC+ZuexAoRo8
 JSbTSqSIJ6RdErJRqlYv22ls=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id aa7dd10dddbfd7b2;
	Wed, 09 Dec 2026 08:09:51 +0000
X-Mizu-Trace-ID: aa7dd10dddbfd7b2
X-Migadu-Flow: FLOW_OUT
From: Muchun Song <muchun.song@linux.dev>
Message-Id: <F88F0991-8423-4051-A9BB-13AA082587BA@linux.dev>
Content-Type: multipart/alternative;
	boundary="Apple-Mail=_55BBD45C-A378-4F19-B3AC-C641F3473B1B"
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
Date: Wed, 9 Dec 2026 16:09:33 +0800
In-Reply-To: <axkJoOux5Xbh1cA_@thinkstation>
Cc: Muchun Song <muchun.song@linux.dev>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
 Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>,
 Gregory Price <gourry@gourry.net>,
 Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>,
 Usama Arif <usamaarif642@gmail.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
To: Harry Yoo <harry@kernel.org>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
 <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
 <axkJoOux5Xbh1cA_@thinkstation>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 9343C12000E
X-Rspam-User:
X-Stat-Signature: f98dj1qs9djs5fh5bcdfsckactq7hski
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796803793-672329
X-HE-Meta: U2FsdGVkX1+Daa3MWmi/AASDMDyG6I9sTiqqFzB5IzsG0Q8n2Yzjo/xi33ywTutJkD0Ea1JhRhj5lVujZTmld2ngVvV/muCFebXFuEOUGnQW8g/ACyxxnY522wwZMURa9/VsT7slll7vLX1cLXS57LFXzcYpk9VhCZjMSyIAtkHz38DEPzJ6TBq3tGVRcX5zMfMwglCGRjWgQ8M2Hy6zHj60XerwPtev3UaIh7veXFoK009KKW1XLCqVPQcJYsf9DVtuUkO+Lt/hiAVEr/aUsHWKQRISmbG0RamVKKU8Q36kNk5TE3WHkgb9gq8ntd+UU9rfn0tyxeGFlMQvwntgtnyOWzMTZ+XBrf3nbJ5bwmo6B8vdnDn3VMyx9vgMrwUkO5vuME9jNdNywY2YIPtdmtjXcflr1FZaBQgxS/Wr+FmNuoNjnR1qWPnAofvvY5/t7xikQOYOMVINe0hgugtqwSoot2Kbj3UyuQ5tCkhFNkp63liyCBzmdF3ajHsa5acW30DNGC/gDOKvexeOKmPhF3+2PPC5m5BJf/HoknV3/jzf6qfyIBz5QMDTxFiZNf+ZDSYmS9MCFbOA3TKsss4oZzq31d7o99H7RTEi9SdnKPj43LieKo30AydoGk91jry9yZGI8i5+BDdvrrZzzmRuXXNPiUwBkro9G61mzZNtvvRwubKpxBWHewbUtKr+waL5QyPHd1ZgYOnOKQyDIH8A6DVHSYCN1/N1uir6jxSKN3R+lDRdwhxDhB9VyQm8tTi7PgsTMB3GCT33tuCU9kchrZ4hFLUpyZmDpF2UEAr7TXUnTyMHfJw+Co2psQlo1bwgcL212H8e6ZwaWoONT2t9JROdoPAycRgJZw3+TRq2gAzsY0DvssrknIy2P/yuGHbJxLi904Tj0+0uuJn4kSLoLuYfW1QWS62Iv4pw1hjHsJvAEI9AE81y7obnN+dKyCEu4w9y90xR0nomBOJYxd9
 hRNokYxF
 4o7MuCvRcuO72/AGqqoNHWVM+eDPaieQXQHGHEZeNWUByEu9CZTfloG/a2phlbYQ8+DGg7MF6ZcXvCvEOdcmR8DmpWvBuIrXtB5WalZOGxiZ9crGY58d4Q/aTAZv1KTWG5PFJeZkYV2lCjHqW2QgUE6RfgG/XNRJ8fzPjK6AhccfFfJLAzf1WBiaX9Zesm9dfBPhuI9uuyscIgi5ARcQkBIZPcvtGVlhIv60XXGuFQa016sbfLIoSX1RB/bA/e1XDXDQzJWcffKppBNLVQSlnvci5FF/2CII/qZCJ0hzq4eKF4HAWbkvijo7D85iMBjcQhHww1eMpNvTwoepmyLLgdskklI2Nx2kuNRagPlyFytyK6b/YnN04Vil/quJ3eYvnfR1PJ3a8tnvWb9sK9i74AOSusQa0pG/OIRixmAPgtG8KA/VnMpK6hgdlMhYnnMLCm8b+eQ882qrqz71LHzDieHTRyUUtZ77Nkyl9NizgxAGA9VPGEg6RDBWEBIiQu871ix1AzaWU9U91k5KtRPBRyhu8cDEacPH7NhjdM199bpJUhLl5cg9XD5cs7GwdUBV/5U56uKoU/AODqP//2ViTSbDflGf2m8t8VK8z/I/iVrD3bedWJXmfKYUWVnRglEJv5sXGUrt0kRmeVkoCRBSowGHkVFAFm6MaG5EHZNMrUmuFoSremqGlbfbi20MAkAvAvSPYh7YqT6wk5EM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--Apple-Mail=_55BBD45C-A378-4F19-B3AC-C641F3473B1B
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=us-ascii



> On Dec 9, 2026, at 16:00, Harry Yoo <harry@kernel.org> wrote:
>=20
> On Wed, Dec 09, 2026 at 02:40:00PM +0800, Muchun Song wrote:
>>=20
>>=20
>>> On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> =
wrote:
>>>=20
>>> A local LLM review of the fix for [1] flagged that with hugetlb_cma =
we
>>> can also allocate a folio using hugetlb_cma_alloc_frozen_folio() =
when
>>> pinning, but these folios are not pinnable.
>>=20
>> Hi Vlastimil,
>>=20
>> Actually, folios allocated from hugetlb_cma are pinnable, while those
>> allocated from other cma regions (or MOVABLE zones) are not pinnable.
>=20
> TIL :)
>=20
>>> Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA =
range
>>> succeeds, the pin also succeeds instead of a previous -ENOMEM.
>>>=20
>>> This however doesn't address the case when the folio was already =
mapped,
>>> so the pin will still fail in these cases.
>>>=20
>>> There is also a user visible effect where pins can now fail with
>>> -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated =
or
>>> hugetlb_cma_only is set.
>>>=20
>>> Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE =
mapping
>>> fails to allocate for COW, it calls unmap_ref_private() to unmap the
>>> folio from child processes and then retries. The comment there notes
>>> that a child may be killed if it later faults.
>>>=20
>>> Before the patch, a pin-triggered COW in the owner allocated a CMA
>>> folio, so that path was not taken. With the patch, when the =
allocation
>>> fails, the children lose their mapping and the owner reuses the
>>> original folio. The pin then succeeds only if that folio is itself
>>> pinnable.
>>>=20
>>> [1] =
https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
>>>=20
>>> Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic =
hugepages")
>>> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
>>> ---
>>> mm/hugetlb.c | 9 ++++++---
>>> 1 file changed, 6 insertions(+), 3 deletions(-)
>>>=20
>>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>>> index da5d04edf7c1..664bacc41d59 100644
>>> --- a/mm/hugetlb.c
>>> +++ b/mm/hugetlb.c
>>> @@ -1364,9 +1364,12 @@ static struct folio =
*alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
>>> {
>>> 	struct folio *folio;
>>>=20
>>> -	folio =3D hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, =
nodemask);
>>=20
>> So the problem is in alloc_contig_frozen_pages_noprof not =
hugetlb_cma_alloc_frozen_folio.
>> We should fix alloc_contig_frozen_pages_noprof. Something like:
>>=20
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index aa1ed599c7c6..589ec20791a7 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -7614,6 +7614,8 @@ struct page =
*alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
>>        bool skip_hugetlb =3D true;
>>        bool skipped_hugetlb =3D false;
>>=20
>> +       gfp_mask =3D current_gfp_context(gfp_mask);
>> +
>> retry:
>>        zonelist =3D node_zonelist(nid, gfp_mask);
>>        zonelist_cookie =3D zonelist_iter_begin();
>=20
> That's what patch 3 does!

Oops, I skipped straight to the fourth one and missed the third. Thanks =
for your reminder.

>=20
>> Muchun,
>> Thanks.
>>=20
>>> -	if (folio)
>>> -		return folio;
>>> +	/* CMA folios are not longterm pinnable */
>>> +	if (!(current->flags & PF_MEMALLOC_PIN)) {
>>> +		folio =3D hugetlb_cma_alloc_frozen_folio(order, =
gfp_mask, nid, nodemask);
>>> +		if (folio)
>>> +			return folio;
>>> +	}
>>>=20
>>> 	if (hugetlb_cma_exclusive_alloc())
>>> 		return NULL;
>=20
> --=20
> Cheers,
> Harry / Hyeonggon


--Apple-Mail=_55BBD45C-A378-4F19-B3AC-C641F3473B1B
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html;
	charset=us-ascii

<html aria-label=3D"message body"><head><meta http-equiv=3D"content-type" =
content=3D"text/html; charset=3Dus-ascii"></head><body =
style=3D"overflow-wrap: break-word; -webkit-nbsp-mode: space; =
line-break: after-white-space;"><br =
id=3D"lineBreakAtBeginningOfMessage"><div><br><blockquote =
type=3D"cite"><div>On Dec 9, 2026, at 16:00, Harry Yoo =
&lt;harry@kernel.org&gt; wrote:</div><br =
class=3D"Apple-interchange-newline"><div><meta charset=3D"UTF-8"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">On Wed, Dec 09, 2026 at 02:40:00PM +0800, =
Muchun Song wrote:</span><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: JetBrainsMonoNL-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><blockquote =
type=3D"cite" style=3D"font-family: JetBrainsMonoNL-Regular; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: =
none;"><br><br><blockquote type=3D"cite">On Dec 9, 2026, at 02:12, =
Vlastimil Babka (SUSE) &lt;vbabka@kernel.org&gt; wrote:<br><br>A local =
LLM review of the fix for [1] flagged that with hugetlb_cma we<br>can =
also allocate a folio using hugetlb_cma_alloc_frozen_folio() =
when<br>pinning, but these folios are not =
pinnable.<br></blockquote><br>Hi Vlastimil,<br><br>Actually, folios =
allocated from hugetlb_cma are pinnable, while those<br>allocated from =
other cma regions (or MOVABLE zones) are not =
pinnable.<br></blockquote><br style=3D"caret-color: rgb(0, 0, 0); =
font-family: JetBrainsMonoNL-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">TIL :)</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: JetBrainsMonoNL-Regular; font-size: 13px; =
font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><blockquote =
type=3D"cite" style=3D"font-family: JetBrainsMonoNL-Regular; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><blockquote =
type=3D"cite">Fix this by checking PF_MEMALLOC_PIN. If the fallback to =
non-CMA range<br>succeeds, the pin also succeeds instead of a previous =
-ENOMEM.<br><br>This however doesn't address the case when the folio was =
already mapped,<br>so the pin will still fail in these =
cases.<br><br>There is also a user visible effect where pins can now =
fail with<br>-EFAULT instead of -ENOMEM, when a non-CMA range can't be =
allocated or<br>hugetlb_cma_only is set.<br><br>Furthermore, in =
hugetlb_wp(), when the owner of a MAP_PRIVATE mapping<br>fails to =
allocate for COW, it calls unmap_ref_private() to unmap the<br>folio =
from child processes and then retries. The comment there notes<br>that a =
child may be killed if it later faults.<br><br>Before the patch, a =
pin-triggered COW in the owner allocated a CMA<br>folio, so that path =
was not taken. With the patch, when the allocation<br>fails, the =
children lose their mapping and the owner reuses the<br>original folio. =
The pin then succeeds only if that folio is =
itself<br>pinnable.<br><br>[1] =
https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b<br><b=
r>Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic =
hugepages")<br>Signed-off-by: Vlastimil Babka (SUSE) =
&lt;vbabka@kernel.org&gt;<br>---<br>mm/hugetlb.c | 9 ++++++---<br>1 file =
changed, 6 insertions(+), 3 deletions(-)<br><br>diff --git =
a/mm/hugetlb.c b/mm/hugetlb.c<br>index da5d04edf7c1..664bacc41d59 =
100644<br>--- a/mm/hugetlb.c<br>+++ b/mm/hugetlb.c<br>@@ -1364,9 =
+1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, =
gfp_t gfp_mask,<br>{<br><span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span>struct folio =
*folio;<br><br>-<span class=3D"Apple-tab-span" style=3D"white-space: =
pre;">	</span>folio =3D hugetlb_cma_alloc_frozen_folio(order, gfp_mask, =
nid, nodemask);<br></blockquote><br>So the problem is in =
alloc_contig_frozen_pages_noprof not =
hugetlb_cma_alloc_frozen_folio.<br>We should fix =
alloc_contig_frozen_pages_noprof. Something like:<br><br>diff --git =
a/mm/page_alloc.c b/mm/page_alloc.c<br>index aa1ed599c7c6..589ec20791a7 =
100644<br>--- a/mm/page_alloc.c<br>+++ b/mm/page_alloc.c<br>@@ -7614,6 =
+7614,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long =
nr_pages,<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;bool skip_hugetlb =
=3D true;<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;bool =
skipped_hugetlb =3D false;<br><br>+ =
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;gfp_mask =3D =
current_gfp_context(gfp_mask);<br>+<br>retry:<br>&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp;&nbsp;&nbsp;zonelist =3D node_zonelist(nid, =
gfp_mask);<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;zonelist_cookie =
=3D zonelist_iter_begin();<br></blockquote><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: JetBrainsMonoNL-Regular; font-size: 13px; =
font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">That's what patch 3 does!</span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: =
none;"></div></blockquote><div><br></div><div>Oops, I skipped straight =
to the fourth one and missed the third. Thanks for your =
reminder.</div><br><blockquote type=3D"cite"><div><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><blockquote =
type=3D"cite" style=3D"font-family: JetBrainsMonoNL-Regular; font-size: =
13px; font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: =
none;">Muchun,<br>Thanks.<br><br><blockquote type=3D"cite">-<span =
class=3D"Apple-tab-span" style=3D"white-space: pre;">	</span>if =
(folio)<br>-<span class=3D"Apple-tab-span" style=3D"white-space: pre;">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space: pre;">	=
</span>return folio;<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span>/* CMA folios are not longterm =
pinnable */<br>+<span class=3D"Apple-tab-span" style=3D"white-space: =
pre;">	</span>if (!(current-&gt;flags &amp; PF_MEMALLOC_PIN)) =
{<br>+<span class=3D"Apple-tab-span" style=3D"white-space: pre;">	=
</span><span class=3D"Apple-tab-span" style=3D"white-space: pre;">	=
</span>folio =3D hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, =
nodemask);<br>+<span class=3D"Apple-tab-span" style=3D"white-space: =
pre;">	</span><span class=3D"Apple-tab-span" style=3D"white-space: =
pre;">	</span>if (folio)<br>+<span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span><span class=3D"Apple-tab-span" =
style=3D"white-space: pre;">	</span>return folio;<br>+<span =
class=3D"Apple-tab-span" style=3D"white-space: pre;">	=
</span>}<br><br><span class=3D"Apple-tab-span" style=3D"white-space: =
pre;">	</span>if (hugetlb_cma_exclusive_alloc())<br><span =
class=3D"Apple-tab-span" style=3D"white-space: pre;">	</span><span =
class=3D"Apple-tab-span" style=3D"white-space: pre;">	</span>return =
NULL;<br></blockquote></blockquote><br style=3D"caret-color: rgb(0, 0, =
0); font-family: JetBrainsMonoNL-Regular; font-size: 13px; font-style: =
normal; font-variant-caps: normal; font-weight: 400; letter-spacing: =
normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: =
none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">--<span =
class=3D"Apple-converted-space">&nbsp;</span></span><br =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">Cheers,</span><br style=3D"caret-color: =
rgb(0, 0, 0); font-family: JetBrainsMonoNL-Regular; font-size: 13px; =
font-style: normal; font-variant-caps: normal; font-weight: 400; =
letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; =
text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none;"><span =
style=3D"caret-color: rgb(0, 0, 0); font-family: =
JetBrainsMonoNL-Regular; font-size: 13px; font-style: normal; =
font-variant-caps: normal; font-weight: 400; letter-spacing: normal; =
orphans: 2; text-align: start; text-indent: 0px; text-transform: none; =
white-space: normal; widows: 2; word-spacing: 0px; =
-webkit-text-stroke-width: 0px; text-decoration: none; float: none; =
display: inline !important;">Harry / =
Hyeonggon</span></div></blockquote></div><br></body></html>=

--Apple-Mail=_55BBD45C-A378-4F19-B3AC-C641F3473B1B--

