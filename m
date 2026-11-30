Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4BA6F606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 08:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cz7d9vm0
Received: by kanga.kvack.org (Postfix)
	id 5FB9C6B05B0; Mon, 30 Nov 2026 03:32:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AC716B05B1; Mon, 30 Nov 2026 03:32:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49B906B05B2; Mon, 30 Nov 2026 03:32:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D58236B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 03:32:00 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5B64B1209A4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:32:00 +0000 (UTC)
X-FDA: 85491117600.01.F5F970D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9B63E40005
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:31:58 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cz7d9vm0;
	spf=pass (imf04.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796027518;
	b=FTj/v5yd8NMvmfm9PRW+Ev7cWm4888QcDpLIlpw5fOk6rWAWwjQLGDi/wx8NOwdZQE1V2x
	dtAAY/0GmZ3IloDZg+7UV6Wbq2Cj23G3Trwa0ZksLSzjWImwlnxMcP8OqWdld2pnhYQ2+7
	j48PgIIN95mjNOj5LGU9eS7Um2gB7C0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796027518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dBDTrSu1bON7E5polBISf5sDmmAUjP2+MYUoYpbtU2g=;
	b=wRJFKLprWNIYY+Q8pEi+ZNG22dn0Dbci8xxTaVD0bXXyOlf3uYaU7rQBz0/Yv29zZ9sV2z
	29sZ44/mhiP0DqRbmaZg9BihFfVeYTjlylQ9EwS764KmXvPe1adzaVz0j4YhdLcdBRZj5C
	8oftKHbIgLTxPQUT5tjzsgtmlhRSwko=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cz7d9vm0;
	spf=pass (imf04.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 01CB261DE0;
	Mon, 30 Nov 2026 08:31:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D41BE1F00897;
	Mon, 30 Nov 2026 08:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796027517;
	bh=dBDTrSu1bON7E5polBISf5sDmmAUjP2+MYUoYpbtU2g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Cz7d9vm00b5vuwWWiKPPSbaUDTBy7HSEZfLFkETnGXW7Ex717Bd/O27EgpkPDhCBN
	 JVuO5LDbdYJ9nhyPlXud59ty1O9MPR9GRi8bBCYpxXMuRy97GGXP1SF3o7A+uVBNYa
	 fqAr5rPR6TwmbQdOiied12XZNy0VM38Iq5iJB21cTBg9gIwisMl658se/s2A10vxMQ
	 DYLdhB0IqP/nZE0eK1B9Usfbzn0BBzLbLNzqYASO9UtUmTZs3fYe5/SeDJBscFrcY8
	 9zhlK23OaQEkd1XMv3PeNU7YJESMgMdh3BS6EFNVLKf8AeYBPBC+5FrpVhTkgwZvte
	 tXHmdthmwxoLw==
Message-ID: <ed04e064-2f64-4b5f-a69b-0edd699838f1@kernel.org>
Date: Mon, 30 Nov 2026 09:31:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
To: Hao Li <hao.li@linux.dev>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>,
 Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
 <awzs9-yvJGGPHQwO@fedora>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 xsFNBFZdmxYBEADsw/SiUSjB0dM+vSh95UkgcHjzEVBlby/Fg+g42O7LAEkCYXi/vvq31JTB
 KxRWDHX0R2tgpFDXHnzZcQywawu8eSq0LxzxFNYMvtB7sV1pxYwej2qx9B75qW2plBs+7+YB
 87tMFA+u+L4Z5xAzIimfLD5EKC56kJ1CsXlM8S/LHcmdD9Ctkn3trYDNnat0eoAcfPIP2OZ+
 9oe9IF/R28zmh0ifLXyJQQz5ofdj4bPf8ecEW0rhcqHfTD8k4yK0xxt3xW+6Exqp9n9bydiy
 tcSAw/TahjW6yrA+6JhSBv1v2tIm+itQc073zjSX8OFL51qQVzRFr7H2UQG33lw2QrvHRXqD
 Ot7ViKam7v0Ho9wEWiQOOZlHItOOXFphWb2yq3nzrKe45oWoSgkxKb97MVsQ+q2SYjJRBBH4
 8qKhphADYxkIP6yut/eaj9ImvRUZZRi0DTc8xfnvHGTjKbJzC2xpFcY0DQbZzuwsIZ8OPJCc
 LM4S7mT25NE5kUTG/TKQCk922vRdGVMoLA7dIQrgXnRXtyT61sg8PG4wcfOnuWf8577aXP1x
 6mzw3/jh3F+oSBHb/GcLC7mvWreJifUL2gEdssGfXhGWBo6zLS3qhgtwjay0Jl+kza1lo+Cv
 BB2T79D4WGdDuVa4eOrQ02TxqGN7G0Biz5ZLRSFzQSQwLn8fbwARAQABzSNWbGFzdGltaWwg
 QmFia2EgPHZiYWJrYUBrZXJuZWwub3JnPsLBsAQTAQoAWhYhBKlA1DSZLC6OmRA9UCJPp+fM
 gqZkBQJqFFy6GxSAAAAAAAQADm1hbnUyLDIuNSsxLjEyLDIsMgIbAwUJGtCBUAULCQgHAwUV
 CgkICwUWAgMBAAIeBQIXgAAKCRAiT6fnzIKmZJIUEADFx/tREzUImHrEwVHeSvDFmA7tJysI
 UVrlvrM09E7GIuzphzv7jYmo8n3ANpCczLEVr4G0syYQdTigaZgv3+FQDIIzhKih1IHhu1Ei
 XHlywNWKnQxxQEUNi5Mwx43wQz5XVw9F1A7gtKBKNtfogO511hAbrzagrYajyQacEJ/+sfhZ
 9Da8ltHIXD8pcYaHUfQgEusCgmEd9+KrUwrTbckFKmYq5chuE6yJ4J0EmWknL096jIE6CnzF
 FRslQ3B1UKDjxVsm1ZHfir5NeWszLkTvGFsddFaWTgh8UycESG6VQzKXjjewXu2pG7YQYRpj
 QKm1W5X2TkwWkXRBZTmfmbhxIUMh3+zf5wQ463rSmDN/8v81tdqBtAW6rH/kzg1GvkaTHXn0
 507yEHFzBksk2viAuIxxr7km8+/KARYLIdGtx30EG8cKzAUZOK6WqxtNCsXUJNrVE8CWrCaD
 icoNu7Fs1c5hmPHdSTnU48ce67449DdnO4neLSNhRiGlMHJgfJUmgrxu/hcYeOZ3haWmEQ2w
 uW1Mh01OHi8QZHCEyAbABrPs9GUgccc/4eYXX9hIgxfSkYzn8f+8NuIFPWl/0uTvjgqU29FQ
 SbzOLxHq9439Ox40G5mS5eZXRGxITYR+6TXvRGI6P/264jvflnr/pDGUttaikU+0W+1uxgKH
 cmYbEc7ATQRbGTU1AQgAn0H6UrFiWcovkh6EXVcl+SeqyO6JHOPm+e9Wu0Vw+VIUvXZVUVVQ
 La1PQDUi6j00ChlcR66g9/V0sPIcSutacPKfdKYOBvzd4rlhL8rfrdEsQw5ApZxrA8kYZVMh
 FmBRKAa6wos25moTlMKpCWzTH84+WO5+ziCTsTUZASAToz3RdunTD+vQcHj0GqNTPAHK63sf
 bAB2I0BslZkXkY1RLb/YhuA6E7JyEd2pilZOrIuBGl/5q2qSakgnAVFWFBR/DO27JuAksYnq
 +aH8vI0xGvwn75KqSk4UzAkDzWSmO4ZHuahKtQgZNsMYV+PGayRBX9b9zbldzopoLBdqHc4n
 jQARAQABwsF8BBgBCgAmAhsMFiEEqUDUNJksLo6ZED1QIk+n58yCpmQFAmfIHFQFCRYU6J8A
 CgkQIk+n58yCpmS2PA//bqN1LfcotmArgElsa+0EGZSQlYgK48pm8WAeTXTngudP9IJ4SuKY
 HR5RNjHcBeqN+Me0zxRqYzRb8nGanHEkDyf4Im8DQM8d6vbyU+FcPmG4skud4kgS1zMHnlVd
 SXfSIwKC/hKgdHG8aBV7545Lz9X6Iohea+94wneD0aw/hqF+QWewGZhWJriWAZtvEkzNjQOi
 4U9F/trLten/x7bpphDSnDMKJtITbtzATT1Dq7o7VpIUK1nCTQALMuMjKCdi8OdU/+V+R3O4
 0PXWvX8qrvqYapVbZ+9KqT74FsuB0Ya9uXwgBF2Q6cRuETZk5vqaqKxzqoQZCO8AOz/58j6O
 2RHNy/mZEN+7tJ5Tsq42zVJ4jxsT8b9YplavCMsnBgDeRWhcbYhCyttoL7nYISyWg4kQYZ/P
 wIV3OuNv2f8iKYsxNsRuClOAF82+gvqOy1/1pprFjy8uo2pkoOrb63aOP3vO5VHnRKgra6dq
 NcaZ+c6J4H+nEJGi2SkHAUJz5oBzuThvPudLvPA/SK8sKoM01IRxSihev/S/5WLazXB1PGem
 OCbvzC1IjWJJraxiDJ5IygokapUa2RP7+WBR22skQ3SSl6G107QgWKSyTOGWEaRmV53vxQLV
 jXuCmzSSasTL60zq5yGrT4/DYQVSNEUiUbG4pYekxJujNeEDkUlky0Y=
In-Reply-To: <awzs9-yvJGGPHQwO@fedora>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9B63E40005
X-Stat-Signature: bqiihg7dnqujr4g4pjam4dyx3e7kdu6o
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796027518-959938
X-HE-Meta: U2FsdGVkX1+fR1Gj+yN9YkpcEkjatj+DUvbJV8GvVoY83x8qckoBYc8Q2FOLwmVpw3kanv9CjhhJArZfHilxXmuZvmVYlX1dHNfxmTJVbGXbiq6o3RcFyXfbkZOcbvYmV31WTsMYwBQPzmrbY2OuFQR5RUGU5u6EIccgL5yK69Si8dp/s73xsdvXUZ6QFTLk2UpJR39NG4R5+w0BoisHwCCWItDEbUtdPM+k0982JFenDtHCTkmhyyTxAFaUApO4C9mG3R2QFycrRq0UQcBA3BeQZTbLium1RFJxh1EHlB5lKw7DeLkY7/2cuwNEYHzoJgevluUPXvZORbkhWYqv8gG2Jqt8mtOZvs89M2tIGWXch+GImocov2MB/iINmWaFKwJQVq4R5U+WU747WsNwU+SGWHL3CN/eJn5p7nj+21ve+JaE/DkKiL4MtzRnvgUshf8w26KLJqfuDP/U5qUkX6saj6eD3WCBYxeJ133eKiXRFvN68Z0MfpQSGSlY1x26YT0/oYic+NqcnAhLjupTYdr5JApojOw8WHBhmtedVl+VGAQ8TvYNAPns3LF7D2ClB9jp+f3yptuq0nBrUeB2Gj1mVWs93mILx0261s8Ef2z0MhbvEYYhpo1be1vjfPiMUG5GIApDLyiB2g7xZTQ8z+7eElDod2aJ9PAooYAJlJS0QRsYCtUva1vJy3/YOmtdQdwIaSJl7Gb5R7UfudLsVbFLnaEoIKq/TuDzX/i6gjyV7NaVy/eX1LnjXWbaxwh6j0TPtpFmSX+8I7k9QQGzuzVT1WazVMCtQFi9dTf06eWeN4hx5514KKtdrDpeqgcf+Uw6/f5IQYqVFKj2/v/lKGHhuWEKWuxeQ+UR11MidVAePcFnu3VUIsfl1uycA3VMYFuhhR3sFV5r1Kda1WJyGbHrZ7JOoPA3/2K4PJpTQxJXYeqLL9jC+l8fj+qqzICojH2MI5W1LVJY/SeFgwC
 mLGCjhII
 s9OKDn4AgTsoqRVuK+UZLOEZ57oBCxmebvUckyfOZmjefO0JPeT2YfOPmpcrF8r8jhiw+VMfLW74cq/J5eadLaJZfE1DHDICiELXFpEk8zInkK5LFESCisa72Sv+VwXkcE4zEERfp+tllrxSbRnF/iOkXJoLmi7IrFzijn2TQjqgaVcbvOFgOwVokyZ10SXz1tOX2P9ZqCYJThOyreMmSwDZXMOs0HDlELQnsZhkVDdtAZ0lDh8gRMEVLqUFEqxxvbM2LWR6fjxgva+HSsaUkpGeP0hzVtIkPuNjLm2P04CYrhY6jABGzYrnU8IAe5wM97XZK3fhqRfNidKSpVMulo4TpbJofki+L3gidjPa852qy1au4ptJ2/WcoBf9LYlZ3nAbhiTXaPgy2rbomQaiN6O+S65vtOYOZYOHQ2Xgnz3OLEbc4uAqFDErVFMgW8+hR0hPbyIEmhEbhgJME3Npb86N2CQJyw8ivYNkcE/b9azbj8pPIKHgbDpqb7FoB/nc5ORT1T4aVihrvN2OkSua/AyxKmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 04:34, Hao Li wrote:
> On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
>>  
>> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
>> +		unsigned long align, gfp_t flags, int node)
>> +{
>> +	void *ret;
>> +	const struct slab_alloc_context ac = {
>> +		.caller_addr = _RET_IP_,
>> +		.orig_size = size,
>> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
>> +	};
>> +
>> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
>> +		b = NULL;
>> +
>> +	/*
>> +	 * It doesn't really make sense to fallback to vmalloc for sub page
>> +	 * requests
>> +	 */
>> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
>> +				node, (kmalloc_token_t){}, &ac);
>> +	if (ret || size <= PAGE_SIZE)
>> +		return ret;
>> +
>> +	return __kvmalloc_fallback(size, align, flags, node,
>> +				__builtin_return_address(0));
>> +}
> 
> It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
> __kvmalloc_node_noprof are exported without any module users.
> 
> Could we unexport them, or do we need to export their counterparts as well for
> consistency?

We must unexport them before hch notices.



