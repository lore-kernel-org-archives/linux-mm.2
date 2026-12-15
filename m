Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BFD9606A322
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3j18tDd
Received: by kanga.kvack.org (Postfix)
	id 527C36B05B4; Tue, 15 Dec 2026 05:45:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D9916B05B5; Tue, 15 Dec 2026 05:45:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3C8726B05B6; Tue, 15 Dec 2026 05:45:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 197CA6B05B4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:45:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A597EA0B58
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:45:19 +0000 (UTC)
X-FDA: 85545885558.10.59554C3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 0038E40002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:45:17 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G3j18tDd;
	spf=pass (imf17.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331518;
	b=MxFIz12gahwEaCTLRYQ3kcaRCZQsiU6FjBS1StAQ+DjpIJ/d+v11k0cBJqquZbTSckA9FL
	gU8S1FZQ98/fiit13CrPJaA2wG8D9udu3vzKD5T7CjlysYp57Gcc/ZBj07Qf0KbyVYZ3oi
	RxHlIxcQnL5abgjdHPaOkmtT6YeboRg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331518;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Irc24tuZdeG5U59twjCxsLysav0utzROQUTpaN6wh7s=;
	b=8DKT+npbwfzgQxHeGs0ywS/0g8juD7FU04b22Q6CJsD9oHo9SIGI8d+W11cBAkWlKC5M5/
	hvpfU9Go7hq7MMw+ivd84NQcQi+xDbvsmHjTwXFYUyVCoG5CQ+mMf8tnn8UuCqLC4bFKx2
	Bn0BmfPdPvEKjqo5ZCHhNHeryOfZ2hk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G3j18tDd;
	spf=pass (imf17.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B1BF62317;
	Tue, 15 Dec 2026 10:45:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908E01F01564;
	Tue, 15 Dec 2026 10:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331517;
	bh=Irc24tuZdeG5U59twjCxsLysav0utzROQUTpaN6wh7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G3j18tDdXzGyh3R0LCUVIpeoHW4RoCqWdipEjq+xBApnn88hJEfYFsA7YvOtmCsrF
	 Skjbb3b5bBeqs5YyoTNfGzZb6RqXld8+xx0UuWiwLUJhGXPr3AIRYOpCo+2h98r9Gt
	 MAYO1lvNnhL/Xiwv2vjJyK09H2SqQHixLDv1x3r/gJCwEdbQujrYK9JW2+t0A2FzGa
	 V3e+wv/90bmaP0hHUwSPPGZAgWw7Hkq/rmchoaWYiGU7UZCd+HuxJ1srJnivBpp5qV
	 YNSv1oJlDMPuquf7Eq8VokcBBlDopXKzXskgQ9fhAKqJBF9wTB/H0riS2pgAv1pNme
	 8QQPRh8hYc3tA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Jan Kara <jack@suse.cz>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 0/6] fs: free up FMODE_* bits
Date: Tue, 15 Dec 2026 11:45:08 +0100
Message-ID: <20261215-unqualifiziert-willen-aufprallen-73eabe8318d4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215080803.GA27604@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261215080803.GA27604@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1836; i=brauner@kernel.org; h=from:subject:message-id; bh=cpeuXwiKR1T8wL2L+AsOrJDOUlZMEKU62IA2h70p+oU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIRo1qRRGrCPmAHXGRa9Jq7JqvYeVim2Y0VGLC hA+6VY4NquJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayEaNQAKCRCOsFbVPuyx LYOeD/9oq/ymNKmw4yp5vw21nq2nHlwf0NH/W64bIXO1p98EhIV8sgNXFhnz0AHaBGS1z6dLRvy Vq74oLJM/LJtN9BpJk8AdOE0CUk5SMN064q9bEAbt7+WDS44x/zVX3nMgkvDJq27BWIVocmimfK E1YqeUaKZrM7MXaJLKeSu1x18xNExYZoyblQ+q0qIPQB/LJqXLCJyJvYVO6nFs36fe297Z020Jb zxydjklG7KGwXm64L0Auj9qxjr6XdBH2+TfwCKQjtYfvJQhGgD3zShyHkVP+LbAeA8UPjZBN9ju 0YtEhSKHDyUMcpEgDMqeI2CYnWiWYPq1NLsVbPIUbtcOTRZr+rchbSrq+Qra0oyhGGEo09LCf7j G8El0faeEn3MjM3ElIP0y9LE6GuGKC4ghC7Ub5JwMmQA7qlxelWO33pF/0Kq6bbRrKhSls6z9fV yg493lNA+ubXavZlJoADfAbKDRTvaHZPNpWs2DP4sjNQ//KnzBQTn7kjtLFz1A5X+fhzq6ERih6 +HDa5NT1L9Y6SvhASjDybvaGhG4G+Y1VwY/HVVoCKfT/9iEnkBJIPe5Ctj/KFcoconHdl3pgPky 0o2p5RcK75v+8cC8RgcK5C9ZAT2e39eJAOW5kuxfttkqEfEZusZHrs1qVQVHzZQL4SGwnnA/ftS D4
 +M1bE3ib
 acClA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0038E40002
X-Rspam-User:
X-Stat-Signature: twpi897o4fqc31nmbjjcjki45cdufyos
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797331517-32817
X-HE-Meta: U2FsdGVkX19xVD2X1tJwE7z2JtOp+00Zcya+me3AFs9021yJ0nagBE1vL8zyUsKDaSHCdXh7jk+5h5udh+kyAQgQb7R3zHQ3HsxUSeHyAlkfZeG2Z695pjp6EiaPIrGdPRWkYQZj0dFdFmFBIXMTkxma/LkCGuI2e4AEqDGJdVRw7u9FxnrGzOc2y7CGjgMCL98y3EdV8qZQYRtlzC/aT33vnt8qn9Suh83FqYhie2ZJzsx/qjV4LAJyGdYHkthDjdB4cXlcyote3zG2bHADJPw4V14T+iJBK+sM+q5l7qGfM508Fr7ykY79daskZ237IdfpxjWN1RrUO2SVnhwG0FpPH/TsEZ1iYf6mv755ZIGPnnOjjvaVC2o2WBcEu8zZotrlkn5wYmbl6QLNuyTfcwyihm2QqgPgwoLgvQ2+40U2+PwEO+PIEm0qswSA6UgO60ixPrymmEhNOCI+Ky8tohXD4IyaXWT46Zp3DFgTLbC0XKlmM288H9CSQ0swvRfMUYFEuU/MaA02H20f8rQg1HsChnXydutphhoGIBJ6IF6hFtvon6HG3jMH/zz4yin7rimNawb17NWzXdwLrj6hQL5Yz0dJsGmtidV1orjt81v0/fH/XmScQncWTQjs297kEkq9FmKlrK2efiJMqtJLCFbR4otoVApXzEtiXyp09odJNFtL4oKLaUkLgzMN4vnPppPyq4BTCXWxVuK2OvGnOtJw3IaC48LpwfElQF3TlD5wjCDR+y57YEz/u6x3a9bmVbLdA1cUKhJk7yLrcHTVc5KFw6GvjpAHFbJWV2HQObAYjp1JPHt1jIZ5wKthzednTnqqFmqkPZEQTqlFc6zreaFJBkP89TIkEjXDy00TD4lUcr8MKnMhnkYTsbe7I0FZfjrjZH0j3IRi8yjgW5HlnCD6zRM+OqdGDSIC4L8sy//dNIROXf+f82nIHzg5G4zQNwWdRgOn5wBAvtX+cU4
 zNc4fG32
 f4kQMwqu/tjbl2P7eoM089KiSlnZtDUtBFz+eHjpGUAo96FCE3p1/yZ6L9YCUmPkzguJxkBFh96bnSKxAaiycNVu0/d/gZGaxIS+R7ZjG7NMXw159E4qGk52PHtKOGxNY7u1tvo8OP2Q1Y4RGq8YRN/2Qv9N7FKXAa6SFG3iDyRh/JAbZbnSs9xESarVpLuMz7/aBEJ+XJvTheaWbuouDi+hpreI0yImYIe9443acfnjjiexlHQgOKMORgeHZF/cm5C+Sfw4ie4ety6L6h0k99izp2Qlh5SXwe6Ws/QOH8cgVikQv7Y7+HXLQ5w43R7CDetnV//H+WjgUtvL87+Ht/yyE7Ta+4LjjaU3J1Sz21dv2WEubqUQZzJF3XCb60HGx4VPgg9fz9+pLNCMk+uNQ+5J0mOE16SxWJXqYkjJkqU00NNXxu4x2nDzPD2+veYVeFXqN9ptdj/z5LZ/D2pN9i2qon+lA8qKylQuL84hDgnSaWsYWtKK/TsGmLklxfDnsFR88AG0ow56FX6Halaruie64Bg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:08:03AM +0100, Christoph Hellwig wrote:
> Theres some other relatively low hanging fruit.
>
>  - FMODE_LSEEK should be able to go away now that the no_llseek
>    madness is gone

You suggested that already in 2022 and we pointed out in [1] that ->open() can
clear FMODE_LSEEK even though ->llseek is set. That hasn't changed:

* nonseekable_open() and stream_open() users that still have ->llseek:
  - 19 file_operations, mostly noop_llseek or generic_file_llseek
  - DEFINE_SIMPLE_ATTRIBUTE() with 72 users and the spufs variant
* fuse and xillybus call nonseekable_open() only for some opens
* proc_reg_open() clears FMODE_LSEEK for entries without ->proc_lseek
  and proc_reg_llseek() relies on that

The first group just needs the ->llseek lines removed. fuse, xillybus,
and procfs would need a second file_operations without ->llseek. So
it's doable but it's more than just removing the flag.

>  - FMODE_32BITHASH / FMODE_64BITHASH are a weird side-band to
>    pretend nfsd is a compat process for ext4 and now the nfs
>    client.  If nfs is switched to only look at them in readdir
>    and store the plain offset in seek only like ext4 it could
>    simply be passed in the readdir context.  If not we could
>    either shoehorn this into task_struct similar to the actual
>    compat tasks, or look into also passing flags into lseek,
>    which would be a bit ugly.

ext4 doesn't just store the offset in ->llseek() though.
ext4_dir_llseek() validates the offset against the width and nfsd
seeks before it calls iterate_dir().

So for the readdir context to work ext4_dir_llseek() would have to
accept offsets up to the 64 bit EOF unconditionally and
nfs_llseek_dir() would have to leave the cookie vs index decision to
nfs_readdir().

IOW, not cheap wins.

