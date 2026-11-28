Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8A1F606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MlaVxWA+
Received: by kanga.kvack.org (Postfix)
	id 7FFB06B05B4; Sat, 28 Nov 2026 18:48:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B0726B05B5; Sat, 28 Nov 2026 18:48:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6ECBF6B05B6; Sat, 28 Nov 2026 18:48:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4C9636B05B4
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:48:42 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C786A40764
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:48:41 +0000 (UTC)
X-FDA: 85486170042.12.1F3C780
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	by imf04.hostedemail.com (Postfix) with ESMTP id 992DA40008
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:48:39 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MlaVxWA+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.88 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795909720;
	b=CwrdGdS+OMZ5vzIhzuMTskbGeMA2+M5Wps2hW3J3wkPxq15NvzoiMjnwblPfsxm78nYo4u
	4I+TUBSrwy/Ihjk1HniiN1J70t4OboflcJuFBIwSxKiqPtx3XGPtinJ0s3koOfRELi7DXV
	ZxkSz3zqwSLJCtz5fKVszkkKVYdZdC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795909720;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1OwvkB31rmXEiOonGzAemtunluKbXJCAqa0g+tqqeGw=;
	b=Yr6XKYiiZfRsVjrAETEBqdXd9kaBmqzfnorqt+Rhs8qsoC/m3TPYyDiTRLODMAtznrWSaa
	u7IUHxWtEG1hurN259MD6bcK4syXa3AGhJ3R5EExjEIc/hWhBfj0rM57bQJEpcEOYcWkvy
	T+FQNee19Kkp3raImnnkXZe6JFGFvxU=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=MlaVxWA+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.88 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IsABO9cB7CDmakkbD603MbYEGYzPHHPVfoGJ0vnuc4c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795909716; v=1; x=1796514516;
 b=MlaVxWA+SAIbsCkLG6jKcAWcCTrsABNFGYfaFfNR9Y/bMtGJ21o2wSL2c94iwwId4lwXU2O7
 KD19TKPr0VTCxr5B9dtruS8ngazmlTR18SzGtP3Lz5LCPz32v/wjAoiEoRrNemk8CN5+fV1co0b
 vgyMzal4jhR9w0nkUlMI1KVc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 13bd1fac657e62f4;
	Sat, 28 Nov 2026 23:48:36 +0000
X-Mizu-Trace-ID: 13bd1fac657e62f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <294cde31-ffc6-4845-8746-5f5418d8b696@linux.dev>
Date: Sun, 29 Nov 2026 07:48:29 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 26/27] Docs/admin-guide/mm/damon/usage: update for
 user_report report support
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-27-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-27-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 992DA40008
X-Stat-Signature: njwgf94yh7xqa59om7rnizn54pei3mp7
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795909719-19911
X-HE-Meta: U2FsdGVkX1/TXcixcmjciOHvjpGaQqCcJTxXOeUfiRKdaZBQqksJzwbyTbO4gQVAzCEudiNMdFO8wwDcPqD0DYKaqdtMJj/3pRntK4nqM0HqTuYFstPiMzPqs/q/DRE2/Akr6po7xlx5MhdcI1VVHq5S1XcR+pVXwjDP2ZL6GwIMKPhIPKr0yI1BUq9rn0QnllgDiNlxykBXB963josCiWzOerHyu7uxTETY9XGKrjD2Qt3cnF9N+T3mVL8OAjmN9GaRJskmmDjpZ9v3JTpkLuJKnONP+vrYu0seWW3A1xCmIZbZgfskufE2kPNoyW5jRPKaUkLXW8h6O6VRvyUhC0mT6Cu57zt7DJtdim4xoBWTnsuVZV3wZ2P0p0ohoIO0qsSQ11Ohe0ChQo/5tMdEe53IaoeuG23t35dCI5Y7YCixCiUFyKw818aR/FCwhA5j94VZ/kTndhqD8iTmdJiP4XjIF6aE5FAixqECkLG/9kYwzPxO/W/D+jUlVoR0c7/HE3UPXkIyZ1aLBUzi85kimxzIJB0jFzQRGArdVUW7ncscWv0nFP8yV+U04/f0IimpmYlHjT7lP0wvbcx/Tt+nasvdVIkle3E06VYuzl6es3iUhxvZLwqxKvKCBK1rYTDi5F9ZgxWI8uv25SqDRYRRX1RmK1aGRm8q/7jKBY911/U99/cOem6xX3xx00+XK37a3UHHoNaJA0J8inYysY5PFO8s0eF5L2KWyQ70Qp5WcJkI+GEunqzdNr/OURtZzd49+nsAkcZgi/yFOr+MgtL/xW/ZQDRv5yNflMDu3NqBmcEGIZJOkAtaBmHCrobPW61nBLiqsceynVzogorb9YeZuMGfHMdpYu1wyLESvLrGw1+R0Ubt34y4D2PrvaILmFn3hFnBKH6P/LMSP8p/P42kzs0qtiuUiKxXMSsCdcq2YvBkdI6Qq43jI7uGxxzhEKTs83yFaSAGkD4AFGl1o+d
 3sXoTeX9
 /sT6PvZIPHf0l0P8uJCV+fP8+46hICNtyj7XkshJ91K49Ogs1u8KQdHiWWDSqGVF9Ixf7+GTZoPMPd2CLEWbph+6e2QPme2CNbw8m825q32gddoxOrWl9dyPRj1WxSThq6xt/OmJp4I8xdLtkUX+qqy6hc7WmaBDZ8YgLhEU/zKceo92m3dKcPFdI2LxOBO+KraAxyVH2EXF/ODQ9EpSDLtlp8R7Vh1Xzz0jJhBDFK7HRzZ1iMZwoDqAFHaCFqvP139cL8EEBmi2TIG72Mv/NDrp1PIy4uHdrB5PbEiiFMx9LxP0kYT7ZKi1UP8IyvPdUsVFe7Zdrai+vuJji8TXL6zMqs9+sYjo0K5rowg7zO/yarDNlyX5h28Q+9agv4mUPKzL5h5uJ0O5KcDay2Q313y3sFu0aJ0v5bHD2c5ZOppudNR7rgYZqNZsUsVZ2YTOIFzwvbgunsayFKj32SoqyJ05BDnZtLQeFsk9enM8Pw6/yptR3bHH5Tz5m5DYBoxU53V52r+oZ9ghHY/P1HCjRVFL9aNYBIhU7hJz2X+dMHDjlbi3RA2UCwSI8CwR703YbILymUxEmhjUQvmTt9yyFyLhemw+M5G7FdeFhZSKf200Wm2g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON usage document for the newly added user_report type data
> attribute report support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

