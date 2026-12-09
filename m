Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA348606A330
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EhMN2Gm/
Received: by kanga.kvack.org (Postfix)
	id DF0FF6B05DE; Wed,  9 Dec 2026 04:35:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DA1B36B05DF; Wed,  9 Dec 2026 04:35:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C90BE6B05E0; Wed,  9 Dec 2026 04:35:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A42206B05DE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:35:03 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9481480363
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:35:02 +0000 (UTC)
X-FDA: 85523935644.18.229A3DA
Received: from mta0.migadu.com (out-204.mta0.migadu.com [91.218.175.204])
	by imf30.hostedemail.com (Postfix) with ESMTP id 9E1F980005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:35:00 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="EhMN2Gm/";
	spf=pass (imf30.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.204 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808900;
	b=xZz5bkaBQuUrLPK1KQg3OAypd65YTtT+JOG4dEb3YJLiwgzyYvNwzXHiW0nwFGzmQZw+Gq
	DwxvcmV208gHKhJ2D3MJ6mZFzufVrZ5fYfJd/S8RJ0TGeIMK5xdw0X/K55Bvl2L5Zr+HgW
	d6USPjYW8HDyApi9BzBqKSb2Q9CFbA4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808900;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=llRnJZSKinaMLOoaV12cVzRjTitW3gjJED5u07/WRSw=;
	b=LGSIvEgDJV7FwsUusRtTvGBf6GOGZilZLwDmDgsLTaQqeNYFogFaIlbaNtaNp2Y9QkU0ei
	NRwm8a03AV8pzYKWWR2mPcOfSq/kYvOXVCFXPO2GNjBEV/Zj3Ho9gqpdrP4m87Jic2UJwq
	+/PpqW+wbSVnnPJs+U3rLdxvFX2zjrA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="EhMN2Gm/";
	spf=pass (imf30.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.204 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NorZTWe/a+D0sywlQVIg/Lo6sDgAHVcVzc/u/UGEeWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796808899; v=1; x=1797413699;
 b=EhMN2Gm/Ey7ng1Y6nFnG7THQjchsH5PIY9bxOob+5dFJFXOJrKBbTeOoUoh7vlx/wjuoKNfo
 Rs8F9hRrn4N2LCFxXAL8xh0l4X7Z5FN/mubrSEIWMfBthjwg1u8llGIsnjMJ5ug3iRQsfg2t+hG
 xH3j2MI7HwSDrSXuqgp9o03Y=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 5a33c9d26806846a;
	Wed, 09 Dec 2026 09:34:59 +0000
X-Mizu-Trace-ID: 5a33c9d26806846a
X-Migadu-Flow: FLOW_OUT
Message-ID: <a387a40c-c453-4ccf-92a3-d00865e5209c@linux.dev>
Date: Wed, 9 Dec 2026 17:34:53 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] alloc_tag: do not leak module tag areas when
 removing them fails
To: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org,
 hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com,
 linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, stable@vger.kernel.org
References: <20261209020219.509452-1-surenb@google.com>
 <20261209020219.509452-3-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261209020219.509452-3-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 9E1F980005
X-Rspam-User:
X-Stat-Signature: ep47iw16cryh5cohn9axz9haete71349
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796808900-820795
X-HE-Meta: U2FsdGVkX18HMmYFRTjiJWDEwxok4MqSAJQCai2DxgAi4oOfcqfv4Lp27uz+LZmKI0OZKOTADEKl6kDy0SKSdcZcCqeib2Pl497XHsBydSgteU1NE4qhCj2fROMyPqndRMiqC5aNyKPGltrpK5QFi/Sj9UAzs3ZKjp0hrJRxg8JQ83KbzQIg0F50TCF7vzM0HEjtnq8I4FMC/zLSB6chpdMSFeadcT0oRYWJDdvOP+/BpbkPyraAEHHBkUPkU3HP+EY7MOy/L11gzEZzzKw12Ss9fZNdGJraZ0eG3pYqP/HlzSqj5DfWiM5ZS8zlyZEInJsYSaCjLyTkxnyGS57nJDi7bfOmY+K+UA9lFbqT1UuS3QT/fKmTMejjTKmEXdWm9el7DtKfCoM6t20lC62hLy0l7hF1S70Qo1BrT/vv+GvdN5pL3edP8xWmrED5dEmeehdcsq+jIEe8gYOAeJ9iZi2I8Hs0bb7XK21/LDhHDWUcXX42xLNASEsnpIML3MDdHsQZ3VTk986e9dSWD84sxQdKkZT9aS9U/H2/NJ/EAXzzkOvHgSbxmJOksQKVwb+miwTE5zlOcz8Uy/+5Tfi7ZUpyrxwmc8yR4DxUvr2GbvpnNxVR378O9NaLWYZ4NK+NgDL0RQhAAs1IzpvhEBlyskS5t6JtKPE74CVd2ifUaLiDeVXfeYpiDCaOjLcY6VZzj17S/+jYIaVq8WBaaDdFGKtxlwuJ2XOEUVi1JEUs8hl/MpMPC7FptEU0MA9zEZ3Y+WYK1Z2cPSPPXwie92dYFWDEnKMfBiviiz24zHVfMzQgBFoPmFcZdx/LjVJDDTUCtQTp/3BW5S9QqgF1k2R+eElyw2u+Hvsv91F6sFd56cl3m+bJmnlTcTTAACxLb5Kh+C99akskkH39McgszjPs5h2vCBek7eBtAjADZlFtv/cwMfauF82eHl6zML7nB/5MwF9xn1onb0UN/Lee+RQ
 jW/nsLlD
 Abc0YVT7ZMGku0ne0GRkgCqo/N2NDsIcHhIVYI5IHaaKSkN0Uxg7CF8IrvJ/TILs+mOMkk5qUuulN0YVllIiMhr0l6NkMpMZ4ZsRUT4R5OHBMkq0IK26j7zpWbade74BplFLALSzU/CA3Y4h1jCRSTMUlheKL2/MCzELG5ORov0P/7QjjRefZ+ErICTJEvCB7YthOkz5/VkEpfaxxmsvlwOJrEjzHqcJV9JyEFQPfYqzV34jgpP+u27wnCHbcCaOwI6jOuGN/nHZK0LVy1vYduXagDG1vjSAcjaaadENoBjsiiyoEyRcRo8XkS879nFsj+nJ6rtNgcWs/JlLRCWJYgVlNh1AzfTL7i5Qh0ZfUZE3hsaLmqSeJ7TlU2QhWONaqdaJ3DmhMtASYf3PxFJ7sG7yY2Gq+gR9YZnAkA3LX7TfAtivBIu27uTDeaukhK7fb2UvHrmOwQvtejJnv++MpixF8CTIK3HZb1/2IZCtaI8vBKc/7qkQLB1oPE4MSrGpbfBJbkWpiMUXhcG9RnWcgjEmP/7hrFZUsNdkVwSW0Rh0yJ0xHBbNmohTIRRTQT5XFHLDX3y9j45qF032Tl6H1GNCHYP2rr4P1QW/qvBYITeFp09vAqolt2UoZ8h2OCLKqQXyj6GzxMdA2wclv08Jl8gojkOfPZbYS33+Dx4AUEhEcLvgOt+sclvMsew==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/9 10:02, Suren Baghdasaryan wrote:
> release_module_tags() removes the area of a module, and the padding in
> front of it, from mod_area_mt with mas_store(&mas, NULL). Storing NULL can
> merge the range with its neighbours and rebalance the tree, which needs
> new maple tree node allocations (with GFP_NOWAIT) and therefore can fail.
> If the allocation fails, the area stays in the tree and still points to
> the module that is going away. The maple state is left in the error state,
> so mas_prev_range() returns NULL and the padding is not removed either.
> If the allocation fails when the padding is removed, the padding is
> leaked.
> 
> Use mas_erase() to remove the entries. It retries the allocation with the
> tree lock dropped and cannot fail. Dropping the lock is fine because all
> the changes to mod_area_mt are serialized by codetag_lock. Marking the
> area with unloaded_mod replaces the entry in place using mas_store()
> which does not allocate and therefore can't fail.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-55c2bd22-02fc-49f6-9ee7-e43117224340
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
>  mm/alloc_tag.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index b4e55bbf57f6..7c12053445fe 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1087,10 +1087,20 @@ static void release_module_tags(struct module *mod, bool used)
>  		used = false;
>  	}
>  release_area:
> -	mas_store(&mas, used ? &unloaded_mod : NULL);
> +	/*
> +	 * Replacing the entry in place does not need new maple tree nodes and
> +	 * cannot fail. Removing it might, and mas_store() allocates them with
> +	 * GFP_NOWAIT. A failure would leave the area reserved forever, with a
> +	 * stale module pointer in it. Use mas_erase(), which does not fail.
> +	 */
> +	if (used)
> +		mas_store(&mas, &unloaded_mod);
> +	else
> +		mas_erase(&mas);
> +
>  	val = mas_prev_range(&mas, 0);
>  	if (val == &prepend_mod)
> -		mas_store(&mas, NULL);
> +		mas_erase(&mas);
>  out:
>  	mas_unlock(&mas);
>  }

