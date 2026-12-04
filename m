Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01107606A69F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx3VvDc/
Received: by kanga.kvack.org (Postfix)
	id 264D86B05BB; Fri,  4 Dec 2026 06:54:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 215526B05BC; Fri,  4 Dec 2026 06:54:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1053E6B05BD; Fri,  4 Dec 2026 06:54:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DCC806B05BB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:54:39 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7B0A6A7D94
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:54:39 +0000 (UTC)
X-FDA: 85506143478.30.916C750
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id D5CDB4000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:54:37 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fx3VvDc/";
	spf=pass (imf12.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796385278;
	b=A2+ITd+9p6Cj+QaEZRyYuGc+XjT+Ex+GFBtoFQQvWWf6Oj5mYM7tOkQnmvfXOPiChWYeBz
	FzWX3fiYZz7tlEDRTx1nHHMWsC4bZsFYbN87QIKEAsoJsYhqcYlc//aIx4AGBXcYfeq1fH
	cfVtsBMHIstHkud9OH0maCp5y8Wai1c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796385278;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nvxWEYPgo1pZ3qhhzxTOrISOWTDamUtyFgIQ/pmRtIY=;
	b=qjhxHJdeCiJPWsg0EKp7xRrOYOPTP4j/DVzQVUUuDbj3Aazy3Bb4Yb+2S6V9K9jFrqCTip
	4ePmtNP4iw6RSAAJ3i1qdq4zxWQQIvf8v6j3D7gvVIcJFrAxcm1SrzUBms/4dtIOUqyGJh
	JU5b6lCrRahrnXziS9iRw/2pb7vLyn4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="fx3VvDc/";
	spf=pass (imf12.hostedemail.com: domain of netdev-bot+sashiko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sashiko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 52ABB630CC;
	Fri,  4 Dec 2026 11:54:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F5D1F000C2;
	Fri,  4 Dec 2026 11:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385277;
	bh=nvxWEYPgo1pZ3qhhzxTOrISOWTDamUtyFgIQ/pmRtIY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fx3VvDc/8zeDqVepmWs0WsPUx/J5Qnmqxz2+Wb4h8klHLnGFpSZ0v++G7N5EzCNoB
	 dL1bpBN23QhDUtmsdUqkB9hRKU1Ku1OAWeeJXC8AhASSkRTl9RRxxLq0dU2pck70my
	 0zOaiK7MXWEAHeVooMCFl11zmo4M7SomWfsZizwPAyGyCp/Mq1XhJyAF8/yeodRNp7
	 N3LCmSs3IEDXXHyzVYMBJXwBoQlJ4DiFOd7oZhaOOw4EsPAlpEaGEYZCBC8EiCTWgZ
	 JiLBpvkSQs5AHJO7P7yMfZVOf8k2Y7fEQAPNWWvfRiNPC/m7bq93lUXL8UP6UxdwvN
	 +jFs5sbWNffYA==
Subject:
 Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
From: netdev-bot+sashiko@kernel.org
To: herbert@gondor.apana.org.au
Cc: urezki@gmail.com, netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 torvalds@linux-foundation.org, liam@infradead.org, dave@stgolabs.net,
 mhocko@suse.com, bhe@redhat.com, glider@google.com, ryabinin.a.a@gmail.com,
 elver@google.com, mhocko@kernel.org, linux-crypto@vger.kernel.org,
 akpm@linux-foundation.org, tgraf@suug.ch, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, maple-tree@lists.infradead.org, ljs@kernel.org,
 mason@kernel.org, aliceryhl@google.com, andrewjballance@gmail.com,
 stable@vger.kernel.org, david@kernel.org, jordan@jrife.io,
 martin.lau@kernel.org, kuba@kernel.org
Date: Fri, 04 Dec 2026 11:54:35 +0000
Message-ID: <179638527524.3146.15958336218339553970@kernel.org>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
References: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: D5CDB4000A
X-Rspamd-Server: rspam03
X-Stat-Signature: 3z51wttqkzedzhe1fggax71dwtuk3yh1
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796385277-701172
X-HE-Meta: U2FsdGVkX19bmdlFkl8MHcbm7o1Qb5922S6L3TRg5zakXn+4jbi4L1TSLKYam/Zun6FvYsMYExpckjLt6MzWLUD9JCc2aWkadG4cUgFiCzs+DP2gc8yolaw6LF0ZdQvoSe6VYQo38EI487F+k+YFHE2DuduF2y+GxOqq7YSXmIhFBQehOTnE3+i43Bl83KB7KcevtFT3WckFCyEUSK7VquLrNLrZuH1XYJodQNe9vgXhJRNloglIvZAmjdW4Kz+m8Epwux1LG/Mw3ChViL0BV8ALcILuugDxNqno19UnPfu0vxl0bJcnE1z9XDxPhg8SAX4OsyAD3odKkYjf5FLQWHOOwL5WtH8ZeXZ4aS4aPMaUgGqqxc7qnvtVhofCcivM1vUKnk1zJK0VLY66lWqZzQsGeIkvc9vEIdzm3MzibMb0btwnQ5FRugo1KR+vHB5jWx9o26zP5xfRjJPpwhsz/w9zHRu4nnOEvYHqdJDMo8ZBekMh1lE+IPw3M1+ZcbNHI3402K6BTawSFDQ9sUMJxYX4EC39zO2ePdlABmeIqC9PmcbWKYLbGePTvGWbAQmPeXFnUUzXrkgfuMuPpkWD46IAOjqUJob3ayE6b9h1aJqxyUpQSdBw7KrdqhTEZdtVizfl5imNxIMhGBAtWBNWB/UCijSqb/gwVLCm6lVlL6jDoIaW+DCKWtB6bmJOm50lYn7DK3qQ+ABL9P5aiHTskXWZpIJFboEHI/haK1j+wScddOeHdyQVETI46obRbO5cUld68d/nHg1msmduoZJXw4LuGWWf2u5jWK/kPOxV1SugYLtEklDDsZsuIRLJFgohdiyf0ftGyWZpn8iQf8DU9yV9egTW1ccyMkQvgxiwnuo4AYI2bvBcV2nacD9jlLG4wbawlSu2DkrVJAwjPLBs+kCMRE4QaSzmOLL2xOCGmZCRI8LwRGY1AOcnmxiDkGVkQFHeOTFXetbPKwb1NHS
 IcP4NXcU
 IYG8SSnsmCNfSRsrhLuDq9atgbR+XVyqj9XGuGNKW/Cz8ofGyaHY1TX2qnXknhYuyxMnVVvchB38i6GGZmo+lUDsugjrQQ9DWzZCzjF9ezAiDJljz6fmrufrxL1YkIPDW2WhlpUMViPf0K6mdSj7f21KxK7qlmVxyqVPJmDFxLvtVKx6OUvKElnBu5aovRGZRHUzzph8LLjgLuO/UvdVXGPY9zkPYQuueMv1fIPDxv9ouKvYE+dvju+8H7IE38MGVt2qkCS/xdrrU3An/O5M1smw4DT45HIxAIQeSqG+iYyA5lWJStX8btRjzq+x1w+LHPjkQzsDz71k8hESeWYkoWXp/EUEbnl0st2uY1l+2YRBxUm3cdDPzhq+NSoOrZ2jkgab6NlcWaYLAAvyx9RO5utiveA9OiPfiAw8n6CQvn/cLnxBOZUfsVyrUj7fNVlsXv9DvqepXCaRj5JZ6qeSM0/Ry/+dJPdnNWCtxYRKGfmkMboFKsgK5iktBXaPJ9bVk63GDtPaE9HfAId2kgfD/C6fS8CJG79Xg5C27ktV7/SUW+Az9PvuCNrX/0QmH91T/GS68AD+98Q4xNuvpdxH/jrw+qvkV2ed30/iIG+F3RMBGYrkfDrnJFBOyUHmQPKCGZRSwxtU3qXTJjgPz6NvmRg5qgsjacK0ZGOcRSUhv14PqUjJz6NYWTLFakdBb9tItOOXAFzqqqHJ63pMy+RW6Z/gTSXk8EQTOLtcOvm46Koiq0M0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Incomplete fix: the TCP BPF iterator keeps the same
  kvmalloc(GFP_NOWAIT)-under-BH-spinlock deadlock that this patch…

--

bpf: udp: Do not call kvmalloc while holding BH spin lock

With this patch, bpf_iter_udp_realloc_batch() uses kmalloc instead of
kvmalloc when it is called with GFP_NOWAIT. That call happens while the
UDP bucket lock is held with BH disabled. The vmalloc fallback in kvmalloc
takes plain spinlocks, so it can deadlock against softirq users of the
same bucket lock.

> diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
> index d784faf939c3b..613ea92e95b18 100644
> --- a/net/ipv4/udp.c
> +++ b/net/ipv4/udp.c
> @@ -3886,8 +3886,12 @@ static int bpf_iter_udp_realloc_batch(struct bpf_udp_iter_state *iter,
>  {
>  	union bpf_udp_iter_batch_item *new_batch;
>  
> -	new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
> -				  flags | __GFP_NOWARN);
> +	if (flags != GFP_NOWAIT)
> +		new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
> +					  flags | __GFP_NOWARN);
> +	else
> +		new_batch = kmalloc_objs(*new_batch, new_batch_sz,
> +					 flags | __GFP_NOWARN);

[Severity: High]
Does the TCP BPF iterator need the same change? The TCP twin of this
helper in net/ipv4/tcp_ipv4.c still calls kvmalloc unconditionally:

net/ipv4/tcp_ipv4.c:bpf_iter_tcp_realloc_batch() {
    ...
	new_batch = kvmalloc_objs(*new_batch, new_batch_sz,
				  flags | __GFP_NOWARN);
    ...
}

bpf_iter_tcp_batch() calls it with GFP_NOWAIT while it still holds the
bucket lock:

net/ipv4/tcp_ipv4.c:bpf_iter_tcp_batch() {
    ...
	/* Batch size was still too small. Hold onto the lock while we try
	 * again with a larger batch to make sure the current bucket's size
	 * does not change in the meantime.
	 */
	err = bpf_iter_tcp_realloc_batch(iter, expected, GFP_NOWAIT);
    ...
}

For established and request sockets, that lock is the ehash bucket lock.
It is taken with BH disabled, as bpf_iter_tcp_unlock_bucket() shows:

	spin_unlock_bh(inet_ehash_lockp(hinfo, st->bucket));

The softirq path takes the same ehash lock with a plain spin_lock(). One
example is inet_ehash_insert(), which runs from tcp_v4_syn_recv_sock() and
from request socket hashing.

Suppose the batch is larger than PAGE_SIZE (more than 512 items) and the
GFP_NOWAIT kmalloc fails. Then __kvmalloc_node_noprof() falls back to
__vmalloc_node_range_noprof() with the same flags. vmalloc takes plain
spinlocks such as free_vmap_area_lock without disabling BH.

Could this deadlock the same way as the UDP case described in the commit
message?

CPU0
  bpf_iter_tcp_batch()
    spin_lock_bh(ehash bucket lock)
    bpf_iter_tcp_realloc_batch(iter, expected, GFP_NOWAIT)
      kvmalloc -> __vmalloc_node_range_noprof()
        spin_lock(&free_vmap_area_lock)      <- spins

CPU1
  holds free_vmap_area_lock with BH enabled
  <irq, softirq runs on irq_exit>
    tcp_v4_syn_recv_sock()
      inet_ehash_insert()
        spin_lock(same ehash bucket lock)    <- spins

As far as I can tell, TCP is the only other caller under net/ that passes
GFP_NOWAIT to a realloc_batch helper. The Fixes tag points at
c6307674ed82, which made both iterators reach this path.

Would it make sense to fix bpf_iter_tcp_realloc_batch() in the same patch?
If not, could the commit message mention TCP, so that backports don't
treat the regression as fully closed?

> 	if (!new_batch)
> 		return -ENOMEM;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/aw6KwbtmeFFSf_MS%40gondor.apana.org.au

