Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF79C606A338
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RjUBdG0D
Received: by kanga.kvack.org (Postfix)
	id 8777E6B05B2; Mon, 21 Dec 2026 21:36:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8282C6B05B3; Mon, 21 Dec 2026 21:36:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73DFC6B05B4; Mon, 21 Dec 2026 21:36:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 50CFC6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:36:45 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A6BC3A16FA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:36:44 +0000 (UTC)
X-FDA: 85570055928.06.4D5DD21
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	by imf01.hostedemail.com (Postfix) with ESMTP id 8B9124000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:36:42 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RjUBdG0D;
	spf=pass (imf01.hostedemail.com: domain of kunwu.chan@linux.dev designates 95.215.58.139 as permitted sender) smtp.mailfrom=kunwu.chan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907003;
	b=HHUv4+jnTN8GvFNM01vetp7VXD0LbFtrthL1t5WBgq04hbiSq33jcfhnfKd0vjgaPLLENS
	rOssTyTU25osPzL6gQVcDk4HUGBqF/xwj/q9oH59QZgegl2+sWqeyHjqZGLzX5TOYVuTFi
	B4j1NlAS4D5YyfdwV+TPh2ixJc5Sngk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LhPwMArNbe80MnjokXa+dCNAWF2a//kNuyO++oSLClM=;
	b=Em3chAnzSllnw2hR2wdcydppFcoKZdvP0g1PELwPnxKfL/mcsG16tH68/9Na5wGgXs39Nf
	M/KJ2bTxytzfJffI6GfFxSEWrkFIJi2oQMfIqRU+giVvIIapkGRy7X4O2pJ5g8UycRDmDH
	bBqljddtOKLS6EUObXbE0d7AYIeOoIg=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=RjUBdG0D;
	spf=pass (imf01.hostedemail.com: domain of kunwu.chan@linux.dev designates 95.215.58.139 as permitted sender) smtp.mailfrom=kunwu.chan@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=qC+aa5gv+UPu2Rq1FLzlVAyQC3H3cieHTIOBOP/0FV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797906999; v=1; x=1798511799;
 b=RjUBdG0DHF5Uidau2/IBZoJOUMRsue54z7Of3QyutbHX2jfywRbQ60DDNoNPDuBir96wkMzL
 sbYUIqwtPYLZSNdLWh70hz5tHrR2L5CkD2hbMSHUvpZ+WFspwfFAukO3gtF1XQ2fT0gvopVEGGx
 +kBTWQhfW1ht39Zd1H7nWNP8=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 78839bc24c27830e;
	Tue, 22 Dec 2026 02:36:39 +0000
X-Mizu-Trace-ID: 78839bc24c27830e
X-Migadu-Flow: FLOW_OUT
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <DNQWU8M62M6N.1VXK9795O6NG0@alps1.migadu.com>
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether
 swap is full
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li"
 <chrisl@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Nhat Pham"
 <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song"
 <baohua@kernel.org>, "Youngjun Park" <youngjun.park@lge.com>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
To: "Lian Wang" <lianux.mm@gmail.com>, <linux-mm@kvack.org>
From: <kunwu.chan@linux.dev>
Date: Tue, 22 Dec 2026 02:36:38 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 8B9124000B
X-Rspamd-Server: rspam03
X-Stat-Signature: 88fgnmkuahniqegspdf1rqoizmwpangm
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797907002-992375
X-HE-Meta: U2FsdGVkX19Rr2b0elNZQez16A/0dxHdA31xtqdu0GqjgCBiwFOGFF6sSXW8Jm/DohipwditMS/O7chiA99HbHSa5drgQEM+EsjXtVWJr7/j/pbqcZ3rZertV/T9xKJ5Y1ibDZVcxhmHcdDamfWVon5Ca54xnTUwoY3ZxgDdcwA7LlqnXBDA51T4hgncHyWrP9HHIb6HyJXJN0i04w5g4z2LOdTFXDC+dXstt77JLJhu5D5xB1IG2zoIwk1aEHGu8Gkjv/ak1J2zwOqEOmGQsUo7uedbDt/O+yuggV3hdL6bkCG+v8NKHvZ7tE2zluHkrYrCfCiALgtExJ2lH37g2oipO+G75xMa8T0BrN7qRa4LoCgagECtTdApNvphRf0gsE96mfbNcv2pMtOPJKtf/nKAJJ57DZCumjsX3r5zwolMSH40XOOtBjE78hD9Q5iJNDzrRtIECIepo++hlkvK0P/dQiycqyFjdzyuqINnI3PoTDwNP0jVOlqwn21gljXNyjSCyQ60g590saISdSIpXBPsei/yuGZJVaC9Cf2nNetBDznrYGBcMcgGN+a6njbB1YgGS+t/acQQf0lwfrF9TxXIvbo1sUnNPvE/Q6iDLz8TCKDnuUj/5pf97ibZcZlbZmg+OquZWzSLdAYZKOvjhrSCkNprbBZTv8vbuHN9zUwPSk9eJqRwhj1JndZjjjRKu8Hx8Zeh4PM7sDheNfDw/fkWsIRtMaxZih5wP3sNqU2S7Ub5rrfhpmIJzyvfu3xKsJBSzqs6Lp7njoMb/4LTlupSdWvVw9qsQw/xq1V9rdZrxfwf8os4PggHW6Urljr5oWkXy7XZT/0g/8vd7utICxvUCkbzICDpJEpszlWgcDVWQt++5d6omWzl1hNXYj2MXGFnHU8IEycs6i5Lssoo29sckILi+P6QUY2uaohF0Uf6C9lML9WFQlDvdsGJKqSasPPgkxJ1UkB1r7CRHXg
 ejcMo7vP
 xupwgNKPSZ8mM3E+E28ksKSGOE99IFDpBto0s3yu1EVdyJ9PRY+rwOmNLuPqp3VG3dRKDpWnCp7aoluIH6vMxVivAAjpd6YjmBJ6hXRlZhBuIR6VLsdCuxSDdDEdNKbFtHdeUX8JjW2EllML+ExmA/Ri6tQWkoeHuZyNYmetjEO0UoRI90r5w7gBtPH72W8A9oCIg2frm2ZCPSrvnmwjb9tZTCK4oYOa8xi6x6tlVHZhau6ZTdGduIAGjlAMaUgOGb8h0/ur8iA8NhzjnWtdFzilvXwZWQ3q8b7D68NqS2IEdpxuq8iwcArwLlyXzdflA6z+F+Ge4dcoJQ8lLgQGLndHWIDbmtj90KV9n3m8zOFups3iJPUBatpfFtkYmIYAWMCwlawL9FBjk43a3bM542O1mQWbeHwHJa4mJw8kJ6Kph8yzmHTBpNsYj5BlhgDmqgCrCDXUQ165yQZcltchkurw6MIc0ATn20uofsPjPu4cmWb72x7J2KehsxJsmRGrxQO9DZq396pf6Q53VTA9PmBDufVQS0aeXiqsn5LeqBLi5Dk/SpbTbDVVQ3pXXsZT2JcsDj1gkDI2NNOy5ZRol8lXjvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/20 22:26, Lian Wang wrote:
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>=20
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>=20
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>=20
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>=20
> The xswap v8 series also includes this fix [2].
>=20
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>=20
>  mm/swapfile.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 29a53951b628..3c79ff7f53ff 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1326,7 +1326,7 @@ static void add_to_avail_list(struct swap_info_stru=
ct *si, bool swapon)
>  	 * that updater happen to be here, just skip adding.
>  	 */
>  	pages =3D si->pages;
> -	if (val =3D=3D pages) {
> +	if ((val & SWAP_USAGE_COUNTER_MASK) =3D=3D pages) {
>  		/* Just like the cmpxchg in del_from_avail_list */
>  		if (atomic_long_try_cmpxchg(&si->inuse_pages, &pages,
>  					    pages | SWAP_USAGE_OFFLIST_BIT))
>=20

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

