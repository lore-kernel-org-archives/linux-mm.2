Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 508B0606A69F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izWNx/a0
Received: by kanga.kvack.org (Postfix)
	id CF46F6B05D7; Wed,  2 Dec 2026 03:46:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA4AC6B0612; Wed,  2 Dec 2026 03:46:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B95356B0616; Wed,  2 Dec 2026 03:46:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 919056B0612
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:46:42 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2F3D01A021A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:46:42 +0000 (UTC)
X-FDA: 85498412244.06.D7659A6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 68D0F8000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:46:40 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="izWNx/a0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201200;
	b=RHt7jDelpLyhnfIcGWeY+0dyzMP2DyOjzccAaXOUyBSNp4eyelZDik5yCmbCGcmTH1SefA
	KbshmvQHNfpDzbg6/GABTMCt6X1fKiiGUSHrn87IauDpSEXG/3zA7z/NsqytPEXhnLA3II
	0vG2CnZ2hQzLVLDNUMyffKtV8yqp6Qc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201200;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yodzL9snWBlJB6Qaw/zqDxIvJGpQw921hD5P90qh9xw=;
	b=OiIJXMMqubGvw3FFNLpc5UEIoz4fspySkve7zIBculLWqQeHSfA6oJP2dTAPn4NkQ3S9jD
	LsN/lHJV+GRyX98QfHnqS7dxClA9K0mOaHSt8l/aF4bFFAvbQaVwsNGbXMphdjy+ubFzVa
	XIKyx7TxIFUrnLf0vi0MLFIWpImwRXw=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="izWNx/a0";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC9C661B28;
	Wed,  2 Dec 2026 08:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0348F1F000C1;
	Wed,  2 Dec 2026 08:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201199;
	bh=yodzL9snWBlJB6Qaw/zqDxIvJGpQw921hD5P90qh9xw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=izWNx/a0HGIL2Y36UXuJfUnlL1djQlvrjqkrPVyrqlzAFhyAB+1mwtDdOnIOye6w8
	 PE326x+aXxgm9YK1klLrm9AgsAj2qL7hRijFP/F9gchB0D/kg1AN6jxPwehnsoFY0P
	 5B/mIV8YTEV9ePwN86V7VCdHHSK9fFLegVN9WpFXpwAZ2orS7ivDO36O3lR66FjkdZ
	 YwNnv9Vwa9j2IgujcxkyLK0cu5MjEojQN98jjwxpfmj08bX26ea5nZv2q90pVQY05g
	 46U49mwYRower3QQbs1UBDm4fkvk3lnIcfRlcSCpbbztaLs0bmAc4Ri2J4Cceb1xar
	 1/o9+4XyQ6iyw==
Message-ID: <a1c56b8e-d69e-473e-93cf-ec05e6f730ee@kernel.org>
Date: Wed, 2 Dec 2026 09:46:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_owner: document shell usage of page_owner filters
Content-Language: en-US
To: Mauricio Faria de Oliveira <mfo@igalia.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Zhen Ni <zhen.ni@easystack.cn>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-doc@vger.kernel.org
References: <20261126-page_owner_filter_shell-v1-1-cbbcff2fcb08@igalia.com>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261126-page_owner_filter_shell-v1-1-cbbcff2fcb08@igalia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4etdd9p3o384x1yt8njtxx1qigkpasiy
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 68D0F8000F
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796201200-320359
X-HE-Meta: U2FsdGVkX19bRaxM7QP5yFJjUnKd06Hn3yUk3RiMuZ1qNu1a8hJ9DtI2IIKwOqjU6+fOXRZIQAhKTsR56VnXO/gGI+C0YT6rZ/L3+HTA2+fvdwpVKu2/H2tevvoudZSzYe5QdDTDKc6vphbDkXGxs3I0n3KWECVEJeZANlucOE5i76+hO4qcKhceMaxQczFF/JEtQgRhhFNPOqf10XyHoX9OThueeu2dJUtLVH4bwMWvgxM2syEWs4IaY4YVL5oRrJTd4Zj6/0ac26PF/PoEV8gR64eRpsPsEFbfYFkH+kzx8sKQ0kxBRyWnfpzLR7c8BUIV43iId9E2gCDS0pRocE46nXsp25D1QVFkfs+SESFJVvy9URgYYYk/H2CAoKxdB4gRSS8aXU4d2LhdvyC3z84t/zNfgyp+XJSneSz7NghHIVmnXCpD10xoPoj0M/Z3zIiGL4Lr7qdmIRR6qj4Zym3RwEShwo2klZd9bhKcbHYUQ4VcbZAfrtUnce6DEgwztIF90eY/kkzVQHLlIxxXoU6sr7bhR2Vi3z1dH006e8v4t5k5VPF20Hr+fDFBGed/+1v7YE7nPuuMIJcVGH045+W93yCWH3Sd2zpvVn74CZNplgyiO7oZI3Fc01o3oB+HnMGdweFETSPbbR2VdoimOciuktxqQDgsaLhdx1iIgoIVIKbIAX3T4Rwy4q4hUkS/U3pbgIOWxxHu2wB+71+eJav7ZBPf2y0gVqLTnSRkctUiFjOqcKYoQ8P8+qr+1CaDk9Zeahn5Db2Jdkk0q0GjaG74aD7br7RQ/C0+ZqXLeuS5F4hK082JRHHJaeqIHOrS5ozT5vQpEa8yIkkGNZ+fcWJ57TSd4VnEg2/BOqkil5+5YWjE6Xf3A6FnQsUXm+uLw1E7kzxkFchDe+6XN5vJyCM7w/VRrIr7kvBjZHzYiukdTAPLy8PwKz3pFlX/lExZMhZ/xFyFyRCcp4/mYUJ
 ia7Y9pWP
 JQQHhqooFB106DECw8FwpBGrMZFHdEYC6ld/JrlLcFb9gFHDdTdnEPgLuvrIEKyXlX5p5k5DmUyMmNkH4QGSpLu5GQ7XM0iv7mEPI2E9NyD2GYHQgfvo/9sVpls1snYnb3cXOHJgtjQPKvoWNsY2mo0HjkLKl0oUx1CQESac/QwDDQHG0XFh7W5VMAk39ZpAUhavaRBAVDqtsqdMhdWkSNzflC/bNBtTm1RpkVjPIPTHw8yvhMzDlnU/GJH3w4wvFyir0MU2YQ7IHg8L3RqQ0/D6eXS0sb8DsadG3sf1jS+kLDYtLemiDA/XAENyCoydiKb9PqdzPs4Y5yCqGbBiaUu2aBxLqKaXUGOACZ6K5kBMoZOjbJY6rhWEuKCO5LUJcwR3nqxGfzXAWys5m+9xC4hqW6Ez4m+ORnukVEdI3DnEmBAxM0acr8oehjsNbUZ/Z/XAfJ9j8lwrv8PIYgwVxKkaPF5vDcweg1kchQnNA/ZGyKvuK0bvEwT3rhI3dUMON09wOTTackqVTICbmlFN7NZr3FLZS3wPWb9Evb2No5REEtT/5JMgxxv40UdeZgksM1VkKwGKLYIno+rfatQdmtnqgM5H+W6lHuclSOgylTlcz5lg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 17:40, Mauricio Faria de Oliveira wrote:
> Document how to use page_owner filters directly from the shell,
> without relying on the page_owner_filter tool, with an example.
> 
> Signed-off-by: Mauricio Faria de Oliveira <mfo@igalia.com>

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> ---
> Tested with `make htmldocs` and checking the change in a web browser.
> ---
>  Documentation/mm/page_owner.rst | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/Documentation/mm/page_owner.rst b/Documentation/mm/page_owner.rst
> index bd027377dff6ee8f06462884baee458d621686b7..11fdde0ab77d6610dc3ad2234e30238bcdf1f226 100644
> --- a/Documentation/mm/page_owner.rst
> +++ b/Documentation/mm/page_owner.rst
> @@ -343,3 +343,21 @@ terminals you can run different filters simultaneously::
>  
>  	# Terminal 2: Filter node 1 (runs concurrently)
>  	./page_owner_filter -n 1 > node1_output.txt
> +
> +The shell can also be used instead of the page_owner_filter tool, as long as the
> +same file descriptor is used to write filter commands then read filtered output.
> +For example, using file descriptor 3::
> +
> +	# Open file in read-write mode
> +	exec 3<>/sys/kernel/debug/page_owner
> +
> +	# Write filter command(s)
> +	echo 'mode=handle' >&3
> +	# (and/or)
> +	echo 'nid=0' >&3
> +
> +	# Read filtered output
> +	cat <&3 >output.txt
> +
> +	# Close file
> +	exec 3>&-
> 
> ---
> base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
> change-id: 20261126-page_owner_filter_shell-efce38f24e20
> 
> Best regards,


