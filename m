Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DC80606A334
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 16:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqhUatOm
Received: by kanga.kvack.org (Postfix)
	id 5F10E6B05B2; Mon, 21 Dec 2026 11:18:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5C8E06B05B3; Mon, 21 Dec 2026 11:18:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4DE2D6B05B4; Mon, 21 Dec 2026 11:18:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 276716B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:18:58 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9EECF1A1599
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:18:57 +0000 (UTC)
X-FDA: 85568499114.08.135F5CF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id DD172180010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:18:55 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kqhUatOm;
	spf=pass (imf16.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797869936;
	b=jvZFIuZKhT1DIUAP+T03NWotohrtqikJdcY0ubjuMX4Y2wOfVWuu7Ioz4RrgN1xJvbaBi5
	zTyc4/6D/VNShbKHR6nBPjaULZaqjLcMoloDde3G49j+mupZvFUYEGfOoCs3SljJo7HYDj
	I2gBAZENYTW2CvnoXfGcfnRDFaPw4UI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797869936;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C1PYzHoo3G8vlCJid6P45V4SgtcAWrP3TFKZiq163oM=;
	b=3bPy/sO1emQbxT6hKiavFIWal+iJ70/0P5Pazy4hjI5sS/Av8kI8zoXYxBDeBUicRxYnz4
	QNHbE/MZ3f/uIx6HM0PopZZ86WoJRAy75iQlgwwX4rd65MqIFoPoho9YfeGx7EZmMYf6Oj
	+rTRRryzxVQi4weZJ4Wx+8R/C38WA9k=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kqhUatOm;
	spf=pass (imf16.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 13ADF62145;
	Mon, 21 Dec 2026 16:18:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877841F000DA;
	Mon, 21 Dec 2026 16:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869934;
	bh=C1PYzHoo3G8vlCJid6P45V4SgtcAWrP3TFKZiq163oM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kqhUatOmEFLnvunsnLCItXghhzPaDPk1W5ZYzNSQ3k6KwR3cNcEUA2kiZ38dNPI0k
	 0uQwnm+XJpQzi2yYiuY9bCjbyYUwESheU352AhQ5TCBUvF7fNCnD4XUx/6ZewroEhV
	 hzDVusfmYdCIaxtyaFsq5KdHeZTAALlBpdmCMVwzzDLre0TN1GKdltJebnl47S7vWG
	 8St7lyfKeCoWAnlbb0iNAYmasrWjxUNZ5PON3HIwusKAKshFlo4rLGYE59DpEWt5+c
	 xbdPVMGqhnvtS/38MdSOwallLeIfiQNGhOQ4S8k9N8bz3DgfGEBrCnIorVEs4AQwGV
	 aEJ/R2y9eaoCw==
Date: Mon, 21 Dec 2026 06:18:53 -1000
From: Tejun Heo <tj@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	JP Kobryn <jp.kobryn@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, davem@davemloft.net,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>, KP Singh <kpsingh@kernel.org>,
	Tao Chen <chen.dylane@linux.dev>,
	Mykyta Yatsenko <yatsenko@meta.com>,
	Leon Hwang <leon.hwang@linux.dev>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Tobias Klauser <tklauser@distanz.ch>,
	Eyal Birger <eyal.birger@gmail.com>, Rong Tao <rongtao@cestc.cn>,
	Hao Luo <haoluo@google.com>, Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>, Kees Cook <kees@kernel.org>,
	Jeff Xu <jeffxu@chromium.org>, mkoutny@suse.com,
	Jan Hendrik Farr <kernel@jfarr.cc>,
	Christian Brauner <brauner@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Brian Gerst <brgerst@gmail.com>,
	Masahiro Yamada <masahiroy@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Paul Chaignon <paul.chaignon@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>, Geliang Tang <geliang@kernel.org>,
	linux-kernel@vger.kernel.org, bpf@vger.kernel.org,
	cgroups@vger.kernel.org, linux-mm@kvack.org, netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org, Hui Zhu <zhuhui@kylinos.cn>
Subject: Re: [RFC PATCH bpf-next v3 0/6] memcg_ext: dynamic memory.low
 protection requests
Message-ID: <aylRbd4xbhOTaP90@slm.duckdns.org>
References: <cover.1797488932.git.zhuhui@kylinos.cn>
 <DNOI61CZNXJK.1TEZ3CBC97RYO@gmail.com>
 <d0d78105-7e00-4901-ac42-c303de33403e@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d0d78105-7e00-4901-ac42-c303de33403e@linux.dev>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DD172180010
X-Rspam-User:
X-Stat-Signature: y9d9cuc43giqikgkyicokn5qz4aeh1i6
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797869935-258686
X-HE-Meta: U2FsdGVkX18e62yWtmXiE2uR9/AdHG97prG28qWozRC0iAuLi/1FdmwLvT0noaJ7/Hu+54j2uDlOT244GbcU5bBXK29l5e1YEawkNoQrczSGZI6BcuXbelaDqG+MmNTCiHVjbWEz9C1DzappMCvwFSGkPJmozBtTvZsIp7h3V806lYUKGYDR9uI5p94iC/FdygUgMaRLgTqBi3izLBkaUQiEAfJRUUi47uHBR88K8BllOCecaGFunIZTvsqbGPVflkbHXqFJtSv7pnW/NMXQ3VqTSdFfmaShf3/GyVjptJm0nsolkHhiZrJbgCZUMFAIQucpMplY3jyxplnmMTfKCXIC75U/T4DofPglr4PaabP9OYRRQtXAdkGNj0wIOVC1DXcvQOL50GorBg8dVK48IPMg79WYm91634p2UYw98S/3SXlD8Ngdzjw4fKg45Ri+EVyGAxg6TIwzn2U33bBEdz7l6IFuhqtZIXqUdWjcoZ8whPnB9/CnRURySREH8+l8ytNvcF/CXbMeCMyBUIU3qYRtQb/vFcnnd9eVb44kYqarV+v1W/3ltA8cokyGUndPF6Mw6Jnxv7g4QeKwGlq/UUSxvrg5xx1xnG7gOZAhHnc1muDbdwfokyCcXPcWkmiCe1pmsDNrGyVLhxzoJXrIoMoZMcfTeB8i5fa+3llhhwtDa+gPUUgAGw1+1luT9B/wGUykrbQO1IORo6fAyFweTj9NbfVdEpjiAUtGG6eG46mNfk/D2mljzSZZs8GSbrAmw+pF3jIG9/ZcJryDWkjUKfbEtxb8XDWaD7xbXCschNWxJdBMjmevFcEMvo5cKq17R2eklWhAXk8dt+WRlEQ2die6P+qDP/NnyjnJ51Iibd+bwyAQ5XJbtNMysMBFWiKAz5453xokciXK1yRFvu1ZvvdJ2vHFmtRvMlw5D9lh25DgceWG+1jbYYj+ZSYqJNwk1FxQa5o4em2MByJmvVb
 D0fn6OR1
 8TX+lT7Jx66joNglQ+iLK8m3VTeVsFRerjuBJl9RJEtoc9fI3tZr6iPFqpHKVUPWo0rqI0VkNd3KNm3pOtttjoVmqO9PO0kRDBRQUJRi6gKbNRvV6V22h8vdVG4rdyktghw9r3lnJJNMfekgSL/YwmPKf41e5D+oiIyskP6M32dS5v8Ox6YbfAPqQWPoV5R/GdnmRJj/DwYu9VXGs2Kyw2JLav4s9wBSO4RNoijI6hZ+kn4YbwLhX+ZcPU8BTQYqvZqI3/kg4ApQMTlhEGQtGAPzz6RpDeGEOnBFuTPOA00AMU1nGOD6kIlv4iBaLA+X12yBEHfJFACxooECEwZwOMGGsBC5V7fDpxJCNjc6IodIygelItuVnlJafFdNpGhIkNlrZqXx4+/XWqkezs45EDt6f0C6TxTJ8fE90/E+ywIoR90/3dn4vnzpzr0/Cu+ohlcF7jSFyEDpIXya06TzVNxMfwY4TC+HqFHWcvuqtz2OgXZoE+yNMMvu4xdojx2ktmiNBt99ErmsG9j3uulPRphO6ZHELiy7OaSikwpk75N8VauIMn5zUEA3zlHVRIl8nVAxg+gZ7XvwxiYw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello, Hui.

On Mon, Dec 21, 2026 at 05:25:16PM +0800, Hui Zhu wrote:
> The next version will cover both points in a workload whose protection
> need changes over time (idle/active phases):
>   - the program beats a static memory.low: a fixed value over-protects the
>     idle phase and starves the siblings, or under-protects the active one;
>   - the program beats a userspace agent: the collection-point decision
>     tracks the changing need faster than out-of-band polling.
> Only the second was measured here; the first is the premise I skipped. I
> will not respin until that workload is in place.

It's not a puzzle. Do you have an actual workload that needs this? If so,
what is it?

Thanks.

-- 
tejun

