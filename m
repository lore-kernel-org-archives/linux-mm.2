Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CDCA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOfBYBnt
Received: by kanga.kvack.org (Postfix)
	id 74DCE6B05CD; Mon, 14 Dec 2026 13:27:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7268E6B05CE; Mon, 14 Dec 2026 13:27:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6142C6B05CF; Mon, 14 Dec 2026 13:27:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E39476B05CD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:27:56 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C0430160755
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:55 +0000 (UTC)
X-FDA: 85543422510.10.38D8C69
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	by imf09.hostedemail.com (Postfix) with ESMTP id DAD74140010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:27:53 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XOfBYBnt;
	spf=pass (imf09.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272874;
	b=u1yVDep5ugObQFYhuoThN41YJ2ahTDW2uteQgqcEfHOeVuZKkIp/ncgxRgEw4iPrJKOuDM
	BRFTWUbdxb7UQdLxq8sE0OA8Lt476WE0d6TzVc6t4i4uWYGwxUjx566imE9XbJp3m+9oMy
	Vvwt1E9xI4IUQX8//zkYaEYZESrB4Jo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
	b=Ucsj8HZ+xFuN3Co5w5ioObe0Re7OKWxwB6cCwMiyqbfXwvG0ibEk86ABbSSSSqnM2qVfP3
	elaGVxaDOwNNjsjDPR/gdjtCzaW5+s9B66cFmATEnCGKtNTaB03oS3eUUwo0R5IgvuWBQU
	VhuqWXU7onFU8s4MF/loHE8fCZUA3+Y=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=XOfBYBnt;
	spf=pass (imf09.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1c94c0bdfso626080a12.1
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272873; x=1797877673; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=XOfBYBnt3A48FDrB9QzpUP7HHnDGIASwQlIpGZRdsJCti4Cj1CQHIiaUVOp01mx1qh
         fIPlbqwEImtdOfRH23wAzQXGorozlFD2pSXoZjK3Y5CQgtdBj6UbyZDVDWS4wmYRV/+1
         QepOJxW8m5/uoXpL2owfv6sjl3AkS3S7PQqB3cCySXbQ9zJ6a7K9Tv6GLx3RQCQdM3Cf
         KJU2iwchLkzj3EFSPYUhd2xkfkB5lH1MpMJfaNnpQ1ympJasGFUaj2H7XH8RKDaBCu6j
         LL/SorFwbsjHyGewZr6ZRkxq9MEtkcwjYwRk2pvPbtj4NCFbgGVqeCJ4ZgJ8or/0m8Wm
         goIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272873; x=1797877673;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TSnoq8DSml/+TvjQqgQrWDq/hU6W4vktJahSGFIl1Y=;
        b=dvrWXEzkHd9YcP+JM31Dljs8Wikjxw3UA3t5XhscL96QZrmNpBctfBlmpqmZaFDhjs
         o9N8h+3kZ5uWiv1+qYKryqsoAjK7xf0zsqREcnUV8fFVubfnDycgpSyEri5QSpA8zWag
         xEXROkrZZS35InLo+p9x59EHrFNh06aWnh3J7S3EKBnJfywauEzOXli1wwLqC+84TiUE
         QDnJfZPj2jQjXGWCbj/o4KADc1UZY+AIcX1dc+mUU0OxQuy1sryfoA4OYzsh+IhWuDlO
         taJGM+Nyi4iW4BNR5/C9O4dvy85FRaPmdAKlOJuCVGOvNhbwOzzfwCcJQVoI1GLM9HE1
         4fhQ==
X-Forwarded-Encrypted: i=1; AL+hErF1j5BDEe3Yd6yzr+1KrSijJ4j82RWcAwqDS8AUlDiYuf8uXniJlRp60IwTos2rPm7B3faf2fHXFA==@kvack.org
X-Gm-Message-State: APuU4Z8hRK1Wo74sD5RRCfoP9khGaHSkuTl8Stp/x2vw5bjDhxO4WDJz
	8PWDf/75BazaEodH+xqvFI2M0h9LUhbFQaHUs58BXiNImpcnQ9HNBRW/
X-Gm-Gg: AZFdTZeueNKcy2LsJIa/tQv4Rc4fmNPt/YQr8wtOrMQEgwQzaRq986cRGFLeL8RERjp
	BX/klT4Tky4dE0NjoOM+S2vsvw0qMA9LGmX/1tHsNSZoSMTTV7IsyDEN/oMeeMiHtnvjlMsFyGd
	ApBWYjfZsXPTWwMG10dYiarU/ruzuj5YTpoPwRTaLo0O9fHHqCojlacZlsH7abpUri5iWWACau5
	5SZu8WAz2qff28C9exC/Y0OaM5PFlbUvCMn44NoEryio4Qhhu9sxOWWl8TQ6dxW+pVf656Yg+jg
	e/9qiqSozBkLJpHnB8YbLvkOI0Ol3KURj8WKse9JTKYQgT7rqhHejNrNccaUJRcvhjmVrsSBhDN
	AzPP8VfrYaTV8sHT4d3c4OBa0LKy21kE/PMM59X+BrKnPz9I81UUxKfZHkIDGfICHqXS3WoVISH
	35AdjsasFV3LlEYhW+tdOMlWDhP5Gxtl+F0VI6/tEMLtuV292k+0JfHbdCvfVnoJz+2bDxSIJat
	PTLszbr3JoBHc9IJWcSRcI5iVKQCSkW6IeTgHw3+YscLfp8EhFktneZPpMa4mvdEBXaHDhk2edd
	zU/H9FoUx01wTmEmQu4ChjY9e/tjGAmvT4XiFmTyNxn9QkdAyT/v1kC8Dgzz3jPO4imfd5R5iIc
	6TlLxvOLXQj+k6U52IomEOywLffcFmSUnu15ZCyLtTO6hiAf056uaO1MCO3YFqxc=
X-Received: by 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr7302091637.12.1797272872494;
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.27.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:27:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] selftests/damon/sysfs_memcg_path_leak: use common
 check_dependencies()
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:09 +1100
Message-Id: <179727156988.109.16599159984299142050.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Arijit Desai <arijit.desai@crusoe.ai>, damon@lists.linux.dev, 
 Enze Li <lienze@kylinos.cn>, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261203153215.733163-2-sj@kernel.org>
References: <20261203153215.733163-1-sj@kernel.org>
 <20261203153215.733163-2-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspam-User:
X-Rspamd-Queue-Id: DAD74140010
X-Rspamd-Server: rspam03
X-Stat-Signature: h74du5tdth3yf5krosk5i3wrag9cu5om
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272873-109708
X-HE-Meta: U2FsdGVkX1+XRIkhyXBOjqvJap1O5lweBUPI1IGYZTeepEHmQnSKJzPohIyb8zQGLW0z2Sg1Lg98MHz9QkF3+UrW7rYX9p+dxEnEHV4wdVktL99wxP5WllR7C6Q2SjX/Kmr0S7TDzbgjfUd0RXmJ22xdvfJ/tg0vkVieCXkBv2tsQlRQoDb1nnh/DiW9k1ScqRT1+hgGqXyrS4Kf3nuuCwN7fUa1Pm/DGoH48ALE81gvg/F8oXMZr51enNa230aniC+UH0GH1CyOP/aoxjd4WLBFZVFFkiA+OJok41f/+Zr+big1Vh/CKqQJgNfqZvKmXkS7QPAedmmoea5txzw71PXHsoRqtQytDCYpK/Ok0jQm+6XU3Jf9D7avr8v1tvNj9VkTPj85XR09SvjDATqBjvOGzK++ZTzESg2XbId1pYoRp9zMrNDAWcPEr0pClO8lqtM5GWMIf5EbxeL0vRwWPRmNhHTSUIPuLPoS4WCEVo6uiUSDmwzFIUwXsHQemvLrvhyOXVj4pXby3DV4lLN0/asovbMkg5B107uzaS4cxk6d7rSwqoH/A6r2QmLSwWZgOUTaPtnxrzLA70Pk12lSjhp6GflNRG0Fi96la2Wpd2uE2ixD8iYAWqLnntcX4/j1QKQjWDlTl012BtyNIQU47LxXK8jcgAWetxozjxYDV93L3fJhS33GitXfloqeOfjBlgx/nHr1p/rXIqiBTqmUgFnfOrZMHZCXIu2TxjSNLpaUSFfAPaqAWAnc5HWCzObMKK4keb5hu5ZywCZoJ6YyjVfdJsS6875uR9hXSZYPK1lbrYPPdRHVKmGDS7bhL9pBCUe3v8JrCqtNL7WSOpaDXvLX/F53rebivNMfN2tLjQY9OJHs33uUryBEtFbWXUSb+PgnUNrhh4GJ8JYzOj+kS7Owq6zC6ElVyy/qm+QcG+0DAqxCb14b3zV0GvYZLRajWI+i8R5Px+FAR7ZcD5f
 YnX10cSI
 Ol4WQ11AnxTYXjW72h8/vKqRA7GHZOzPha1h8CxBD1scbPCm5Cw7IqPKz6/Zwzyy04BrwrdHNCFBDT9mXatK/AivVpAl6mZDeSNMzt2P1qXuaUpC0KW8+rkx5Eu6SRaXEWsrj7Xvd7uxB3wcsn5Ztax+hGEpxJoe+x81fhb0dUfZLz5P9+jUhtbF4RNrQZXGd5gl36wlwff/j/G2SLqYpNbBECkIVJeahAUjccedptLJL4X9iUSp9MF30ZML4aLXjYzkToNIeG7bmBvDHE8pj9odv5mAAm12fosS12t/ZSWYPvG5vMR5aYcYpLCjTtpIEXYLNQgioN4HFyLszsYygUbA9GPEw3zGpT8vcPsjYdx0QM5S8rwYI+J6mzi3KzDqJL+xtiyHbYc0PXAo0q9GqkjEZjlP04o2oZPNd3eR5JdKA6ys+ez+66bZ40NJLD46VvcAx3YsW9NyVnfovCX/Bw76LtOiKHyJl36XskwEIOR0gWazGwrtT5fNGtU1SNhVhT4lqcTlpALc/C0M9qz8OEktfRiWSbOGXWYc9p25Fx6SrH3b6YH8NzylOHO6CjcuWmxsnavNr8lFIDBFj4gqW0+ma9fQq/HyKUqpIX6jHSiVDOPVZ6hbTrRtCeJvUfN4GIMIy5QZUwRvdGFUZf5OM7BppuE101eCabqIGEE1qF+sOklZPOMMGruJZc/c2P9V9tB+Q5gt5x92QWiIXbnc3p6mBy+OFv9TFLag7AujD+9LlSF7ce3mXGyZqhxPe4Nz8vVZBk946EEAUaHY01nhMQzwZmeTePXn1+nWA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Enze,

On Thu, 03 Dec 2026 07:32:13 -0800 SJ Park wrote:

> Source _common.sh and call check_dependencies() to drop the duplicate.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

