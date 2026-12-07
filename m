Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95344606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=sBXvxMqk
Received: by kanga.kvack.org (Postfix)
	id B9B9B6B05B0; Mon,  7 Dec 2026 04:10:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B4CB36B05B2; Mon,  7 Dec 2026 04:10:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A62EE6B05B3; Mon,  7 Dec 2026 04:10:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 833246B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:10:50 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 22AF3A093D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:10:50 +0000 (UTC)
X-FDA: 85516617060.16.3531131
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1295FC0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:10:47 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=sBXvxMqk;
	spf=pass (imf22.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.53 as permitted sender) smtp.mailfrom=wy@wyuan.org;
	dmarc=pass (policy=quarantine) header.from=wyuan.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796634648;
	b=kbCS5N7iaVBCKDwsac4uD59wdrYW4Flzv4AI39yVl2VFxAuk6XUilmoDdO/B/lONI6C/Kr
	RXnxuC6kaGaCuMgTZE9gwoGbycjWz1efdxmeq3HAKuYyuSVTaPoD1zvrcQbR1F4erP5K9m
	5hBntos/Yg+hQ/7ZH8/ok/HH7TWPo18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796634648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ED1SElDfM5FYfOjZ1Y4Vw7OssMl5G7rhL2Iv4L2qy8g=;
	b=HH2i6lfq2ir/3qLCkXqY9zh8BEfoDPvRcg9kdOYjGfp7z6DTKDtzi0JC/lfU+fLpHQNJJ7
	p1cLarYL++3lF5NhTlOhdj6bN9bLBMCw6iD0kaRmHjloNlOJWRKxkjWxPGBQAfu+NT3iwD
	AM2LsfKsRtcxXpI8b5QHctkIObrBF0A=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=wyuan.org header.s=key1 header.b=sBXvxMqk;
	spf=pass (imf22.hostedemail.com: domain of wy@wyuan.org designates 91.218.175.53 as permitted sender) smtp.mailfrom=wy@wyuan.org;
	dmarc=pass (policy=quarantine) header.from=wyuan.org
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=RI3C8qKFk8wePGy365rndn3101iuWAp/aATH6Av6Wco=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634646; v=1; x=1797239446;
 b=sBXvxMqkBo61NQoPQnWM9XzOr3//lr687PEC47M7V7+Amk1SHSH/68ml6Is1+lhJs4CQP6UF
 9mIn+xkMWsieyEo+PONlmCW12uSeJ2+LXZEmYM1rz40+tbDFoLfX6q9z/DWqXpAceVypICoCL6K
 r3YomGk8TCHjEFgYDA3H4CMNZVqZ/Ivu8OWz9SLhIWjvANRT2IO2X+rZ+BaS3PyW9a0jRJqZvbO
 CQFPHhNfWX4n2FbXnBxf3E/LIup4BQ0UBx91x63kuA/iA5a3etmgH1+7aeSdntQYIPODcXGqrJ5
 LmYTPDxN1QeLgIkRaVV20PGJ4/1j8ePDLf7avVTYz50IQ==
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 107f98953c918938;
	Mon, 07 Dec 2026 09:10:46 +0000
X-Mizu-Trace-ID: 107f98953c918938
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 17:10:42 +0800
From: Weijie Yuan <wy@wyuan.org>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>, Dongliang Mu <dzm91@hust.edu.cn>,
	linux-doc@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME
 typo
Message-ID: <axZ4EqW2qbNCbv7V@wyuan.org>
References: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
 <axZ2thm8cUF6cuVA@wyuan.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axZ2thm8cUF6cuVA@wyuan.org>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1295FC0003
X-Rspam-User:
X-Stat-Signature: 84mcb1ic5sjohe681nmx7gtoi1pfiinx
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796634647-522997
X-HE-Meta: U2FsdGVkX19CRsyQDHo8ltJxhopfbY2rN+EOiY+Dlnb0lXkN/f82xU9f8g5XzSUWEXXnQezExuynw02QNzWymQn8hY9uiTF0nk1xli9ppVPlKrlazrf8yR2QsufiHA43yy58DYK6clu1sc5QHjHjp0sTny72IFm6yP+VJDgiiyeYRhMQ3HE7GgP+4VHs61OxoTSqXG0wTi28bGTTztYtkKlzSzVjiNKDIh2iQzPKIzKTrqgu4qkpRCqnq1xzcEVDBItV1py1SnEdJ8a88DiwKYesj7+vIL+wR2+XJzo48Xx34C9R/WEmvzwQDnoygyBNTyvpSyWBHREEm08nvwSFwhj4riWOnMblrIN/E96bSZ1D+kL9bJo4/jLeL6Js0ZNmC7IAQB3aVPPH5tnj2HWZCgezFofrOraxmITL3Osjw6VBmuGR8mMTXNcEPAnaVwlBFKsqzLJGoa53WB6Ci62JiQFf74V1DEvA1SCQ/WetxFvn4IGbhtZ/33oRfSWiUpm50XJKAhnDa51En5CZax8Q/eeCuyr/ld+bRqGLwN0GTDgTQjqhz8+2aIXktVoQO6fUWS9gKK1nBcdM9o8/0Q96iiWzBa8sX3m28OYoFGHAPkGPh42mc5IJMfg2oyRPvasHEVzjtST63Y1ZOvur3xkc/bkSZ4jHLNfm3rZQulJbJJnTDEhtbss8La/4I2xQrjZ5TqBjzpGm4HuAce1ADEtsdF+VFmHpwoBnx3NFSAwU1tlR/oAPxLOAWOIHx6+mF8iPq9gw0tX+X79l5M6gcnasItMjhxhinQwoNfoBxNfSf6YX5e/9xrSzaE0eaGjKSgU2FFpqYaosKjEKLfytjKgc3HrfrI7R/VaIP/SoGYiQ7hJq+2fo0oTqdN6XNaFl1bwf/6MBb7Jw7EsDHG5XpQLETF11p7A3nvVDK6J/aWJ/IKJJ+j+HI6MuOPmKPUfZDyrLMaPWuQWb0p7ebLd46Q0
 QrHqCeCH
 BnmWmjJHnenJKc2Vh3wQ/HbQdSghEMdUZVGsa7yOQ43ra/hJvTAAB741bpZgjZVeuQ+mP1TNG+XSG+6PrrFyk3mKoAzSm607JtXAIfHM2kEFbOAM+OEx4X0Org40QfYl7ENLIuJn6Aknfq7YZSP/WKjXIwIYdzLufnXylqHW7c6qDx7j5+ocCZzGNyTQpz7vbG8MnkUjdhtpuDyju/jK0hkWtuWXolJzvkFiFprJUdAiLYHAU/j6u9z/Jx7LVZ1NG2QDX7CFgnxdLnmm8/o6AyuDCcVX6r1MbDnnnGOeDQzondO6Sd2tCsVf1z+KsTfUhctPuBH6n1Sh6lK2hLHgjowfmYfbmH24W1sx3vX7GJa1FyIVf6TmU4V9fFSSleFlpPOYj2tz5/elhURMs8xD+O78sGAoDnUXbCWhwLLjV/YPLyo91+bR4tSej9fQfn0YCTZiL4AckTLks2UyGNo1EDxEITuw/qdeMsCMHfrt2bcGrlGKngY1rcNtmQ6HrGW9rXbhbX8uy6Tv4917X0kbm76chZ80Z6sY1hn7+HI4CbTYPI32rpziA04dUJEf/zZyKs5xzqLdc/cw78dvxIlEsaLta+8R2FE0oBe70l9gluqJSRzcU8fxFU3gGXqMozG+E/crSucJG16zt0qjWwmfMAatVz70729oSMg/qnSuATCUoxNo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:05:05PM +0800, Weijie Yuan wrote:
> On Mon, Dec 07, 2026 at 04:51:06PM +0800, zhaozhengzhuo wrote:
> > The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> > missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> > while the same paragraph already uses the correct spelling below.
> > 
> > Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
> 
> Thanks.
> 
> Would you mind changing your signoff to
> 
> Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com> or Zhengzhuo Zhao
> in your v2?
> 
> Even though we Chinese could tell it's a real name, we'd better
> avoid causing any misunderstandings.
> 
> (and also update your From: email header together)

Oh, looks like you have been using this for a while, so I guess it's
fine as a known identity.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

Thanks.

