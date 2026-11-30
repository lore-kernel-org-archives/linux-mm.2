Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8A6D606A69D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfoDHn81
Received: by kanga.kvack.org (Postfix)
	id C9A5B6B05B2; Mon, 30 Nov 2026 10:35:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C4AFA6B05B3; Mon, 30 Nov 2026 10:35:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B61786B05C0; Mon, 30 Nov 2026 10:35:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 919226B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:35:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 357F8C0AF0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:35:47 +0000 (UTC)
X-FDA: 85492185534.15.FFF5FA7
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 5F203160019
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:35:45 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HfoDHn81;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052945;
	b=ff0OkcNJ2DI3KBfljH+7fWR3MKtgxVWfDwmsMVALS9B+hfT1GtU0U5PEjhsqvH8MDDf5/Q
	9ONPN1Ik2k1MpoY3BLIreUnbLYWerLD9oXOqasPFpXxyCKLBLKRr5s6IY/hh40fvImhOd5
	RSyidpgft6dnvZFQtt+DGSDneD7gyhc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052945;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wQ6JG85yB81gwH07UuqmTgsVrROL+7eCyuIu8kNOAcc=;
	b=bJf6GOFmYo64D6im93azrUAhxD9GRhbGrvWu4lYDfq9OPlIDlWQdkKIPdAm30yvEbNZVgT
	XLJQ6teFZXCfsQPLxk6rjSkReabvE7dGv6CmcT9Mgx39Zi8pw9sORo2oFtN3S1liCm9e4+
	lk8+l3nhIrN7Cr1Kbg2sPgF1u7a0XFY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HfoDHn81;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E54EA6219B;
	Mon, 30 Nov 2026 15:35:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6B21F0089F;
	Mon, 30 Nov 2026 15:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052944;
	bh=wQ6JG85yB81gwH07UuqmTgsVrROL+7eCyuIu8kNOAcc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HfoDHn81CvYJcnKVOWlXo9AWhO5rBQ6nOrOzjNpNGXWzwckXmI0pts1wLCo/wkFex
	 qpJNuiCXMi4Oewzk6iWWc6ijLf1wKfBpXfppx2chQR2ceMf37lNxYUomNIoeYthKjw
	 jIjW4HAlfpT1fgC7snMjRVpA9o4jfYu3aB3x7+GlypmYkttXF9KA6AU+FVBnGAjxoJ
	 Ju0MOhLl+vwStLjHwQnmjToGXFYvsjfSk9bkPe8N/h6U44sJI0OTlXjfDjr2krSw2w
	 FxKz2RuD708m3JMcL6h2t0C6CIhyQoqlOKReHZ/Wx1I6pwtSNAz3VU1HjXgqNjiHH5
	 ryDftgfC2b5YA==
Message-ID: <6c029802-08ca-4858-b0e1-63e40c6c75fc@kernel.org>
Date: Mon, 30 Nov 2026 16:35:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/4] net: skbuff: limit pagecache folio refcount
To: willemb@google.com, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Stanislav Fomichev <sdf.kernel@gmail.com>,
 Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Kiryl Shutsemau <kas@kernel.org>, Song Liu <songliubraving@fb.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Chuck Lever <cel@kernel.org>,
 Jeff Layton <jlayton@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 stable@vger.kernel.org
References: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
 <willemb.135c84bda1f65@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <willemb.135c84bda1f65@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 5F203160019
X-Rspam-User:
X-Stat-Signature: cncw946no8atsw5b3mdhh66g7g4fxy59
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796052945-797063
X-HE-Meta: U2FsdGVkX1/CgFW37LxK7Ld8TnZE8fpR36fR450CwO59TQ4xPaPErmUmzPbz89sKM0oucwQbTlRBKuF8mkevQxiInGRLYCtAIS+0AnM69BlDvI+SS5KRBY38PVUKBiW1PEzT6ml1JlqIYcVjcm3vSIMIBuzKYkawVERO7HeeCa0mSc1bg/rW6AkQ7OzC5FKVKOKKl+DjXqRi7ndyL5CmzljrOfBKc9LCL+UJdju97Jdnv+Wv+HPKI6MyfCVb1Cy0JobApHsE08PN2ah7zqfoOx9vqPB7EPyukpIkgOQ6zKvfc4RHxqcsF0d2VTTP53AIYSzbyuW4iOkYu00+5iUEAyU3iloKGks7RfbpTNqwhsKgwtLtfBfZL0gHfAp7Q0Iepf7aGJy7U7POQWZLe4+zZruLkHCG1QlZdxs1OsuvIKkk8E/Wh6VDSFrXwAK3NQ+f8I2PoozldlV3clulcojxeWnFoTkniwex89/8cyxZbX/G+GbM/HWVnThnLe7++WBk8K1N6jgvc3W2BzAdO5F+rd1bTt7xpayxHNOEfg1O6otvSuiaT5wH5r2Kt+S+fl6l0gZfSYUr/OZXwPrSt4Mm7T75aO1zCDWEpmXejKgVrCWeG7KQFgiTMVoIu0qj0ZKy2bUkZ0urxo7stJgwAK5/8oXJR13VTRe+U53qCR0RvUTpdv75cVaMOsrGigy1J7uDIBw/nY0Os1sVfUQzUPBqwqPeNpLm7R45yzvpzsIxgR2u7+0BExzxRsMK/6wzG33GQy/cA8OCwflt/tqDdrUkQ9pCssyDcxWAZO/vfb4xgb/7z8osGJDlB3aBwCxgtmclDAIRx6J325ewek1FGziS97tH7byusOq4Iy3oM/uYNWU9Sv/Uj13G9herLfAkAnWVnTkU6rhZLpHa55k0srcDZyYuZCNfU3pY2a8eG4vWnsuB9UWOZ3E7UhBAfanBaH2y2pNdV6uOPsm4/0F8EyW
 nzNAidBm
 zYwx+D+KeIQuJ4+9Cn2HfQNr3dmffB9YJqwn6EqloiMz/WNIj2FJsndEhFZ2NERMauAT882rsdRujXs77QZnXK9m1lx6SruRCX+OzPbKa5MPUVMt96C3kwTuxnATt8VU9DuOcYIQ8Oe11q+DCkjADgUwQwFfpKh3kcSKWwiqmKEY4fmhzFz73QbanHbCefcR/o1+XtR9+9EWrLVs5DIwYOQSjfLWWatZjJ9NVyHEJzgWdixECc+6BqIddrGdMh2qxr0VRXIawxLKq9YkB+MzsP5a9AIyLroPqemns0z0RqQpP+RDEJy4L9Kmmq+XDmoGQHpCDfMfn8GrgTX2qeXLgwSmlEaZ/b9UjtyuVWbLsirs2XOa4iFPZsY8MPXIem9GcVAQGVC+GKKOo8KSSTQGJMSnhMTm5WO76ApiUUaV/tyQqiO9Xzdd2AqPnr06l50RogFPv34RNZqx3p6jv+pm0qp3mQQxgLKRW6HWQRt/ZQZ9R7winQ8rLx9dLa09yfYnM++52CT4z/MM0mQuTqBvZHEhs5DCF8KSseeAWrUBUscJsoJ2v9KuQ9OyoAu46UnJIjs+2v0pCll9jp7jlc8IbeM+jakkyobIcpAjhpgbFP6tYQJ8UihZwsFxP2MZSZME9Wg73w11H8xAGBY0SqRdjh6Kup9cTtd5frqjP/vfMiIWu2fFKbXcTCHBgVQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 15:42, willemb@google.com wrote:
> David Hildenbrand (Arm) wrote:
>> Hi,
> 
>> This is v2 of the remaining folio refcount overflow fixes that should go
>> through the net tree, ideally soon. They address the known cases where
>> networking can still overflow the folio refcount by taking unbounded
>> references.
> 
>> The series is based on Linus' tree, which includes the MM prerequisite
>> c6c9a4c1c9a16 ("mm: limit pagecache folio refcount when splicing into
>> pipes") that adds the refcount limit checks to try_get_page().
> 
>> More details in [1], but in essence:
> 
>> There are ways to overflow the folio refcount and cause trouble either
>> by letting it go negative or letting it go all the way back to 0.
> 
>> This is particularly easy with large pagecache folios, where page table
>> mappings can "easily" create many references. The MM changes limit
>> references from page tables, GUP and pipes, and leave some headroom for
>> races, other bounded refcount users etc.
> 
>> However, skbs can easily multiply folio references, so any such skb path
>> that can take unbounded folio references must also obey the new limits: we
>> must use try_get_page() to obtain an additional folio reference and handle
>> failures accordingly.
> 
>> Patch #1 introduces skb_frag_try_ref() and skb_frags_try_ref() and uses
>> them when copying skb frag references. Patch #2 covers rearranging
>> frags. Patches #3 and #4 cover splicing pages into skbs and splicing data
>> from sockets into pipes.
> 
>> We use existing failure paths where possible. Socket splicing returns
>> the bytes already spliced, or -EFAULT if no data could be spliced because
>> try_get_page() failed.
> 
>> Net paths that take folio references that I don't touch because the
>> references are either bounded or the paths are not relevant in practice:
> 
>>   - skb_split(): each reference needs a new socket-charged skb.
>>   - IP-TFS reassembly: each reference needs a new inner skb.
>>   - io_uring zerocopy send: each piece is charged >= 4 KiB of TCP memory.
>>   - kTLS software splicing: only transfers references from the pipe.
>>   - kTLS device offload: pushing the record fails in skb_append_pagefrags()
>>     (patch #3), so a socket can exceed the limit by about one record.
>>   - AF_XDP zerocopy TX, nfsd splice reads, sockmap / sk_msg, espintcp:
>>     bounded, or require privileges / special setups.
>>   - Other driver-specific paths: not looked into for now, as I can neither
>>     test them nor see if they actually trigger unbounded references.
>>   - page_pool and net_iov frags: not pagecache pages.
> 
>> The original refcount overflow problem was reported by Anthropic; we
>> knew that it was possible in theory, but didn't expect to have easy ways
>> to trigger it. After fixing the splice issue, I used AI to identify
>> other unbounded folio refcount users, and it flagged various skb-related
>> paths. I made it actually reproduce unbounded references. These patches
>> address the paths that were actually reproduced.
> 
>> I ran tests before and after applying the changes, using a kernel with
>> reduced folio refcount limits. These tests focused on exercising the new
>> error paths and checking that the refcount limits were respected.
> 
>> These tests covered AF_PACKET, nft dup, NFQUEUE, software GSO
>> segmentation, TCP receive coalescing with dropped ACKs, and socket
>> splicing.
> 
>> I also ran the following networking selftests successfully:
> 
>>   - net:tls
>>   - net:udp_splice_checksum
>>   - net:udpgso.sh
>>   - net:msg_zerocopy.sh
> 
>> If there are any further tests I can run, please let me know; help with
>> testing would be appreciated as well, as I only have access to limited
>> hardware and have limited net experience in general.
> 
>> [1]  
>> https://lore.kernel.org/linux-mm/20261112-refcount_overflow_stable-v4-0-ad3deef0bd23@kernel.org/
> 
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
>> ---
>> Changes in v2:
>> - "net: skbuff: limit folio refcount when copying skb frag references"
>>    - Fix skb_zerocopy() kernel-doc indentation
>> - "net: skbuff: limit folio refcount when splicing pages into skbs"
>>    - Mention nfsd connection teardown in the description
>> - "net: skbuff: limit folio refcount when splicing from sockets"
>>    - Propagate the error through an "err" pointer
>>    - Document the skb_splice_bits() return value
>>    - Update the description accordingly
>>    - Drop Pedro's Ack
>> - Extend the cover letter
>> - The GVE issue sashiko reported has already been fixed in commit
>>    3946899dbeac ("gve: fix RX page refcount overflow from INT_MAX
>>    pagecnt_bias").
>> - Link to v1:  
>> https://patch.msgid.link/20261118-skb_refcount_overflow-v1-0-5551b4954c3f@kernel.org
> 
>> ---
>> David Hildenbrand (Arm) (4):
>>        net: skbuff: limit folio refcount when copying skb frag references
>>        net: skbuff: limit folio refcount when rearranging skb frags
>>        net: skbuff: limit folio refcount when splicing pages into skbs
>>        net: skbuff: limit folio refcount when splicing from sockets
> 
>>   include/linux/skbuff_ref.h |  53 ++++++++++++++++++++
>>   net/core/skbuff.c          | 117  
>> +++++++++++++++++++++++++++++----------------
>>   net/ipv4/tcp_output.c      |   8 ++--
>>   3 files changed, 134 insertions(+), 44 deletions(-)
>> ---
>> base-commit: 63fdb511c27afcebce797e3db580b3534ddfa639
>> change-id: 20261117-skb_refcount_overflow-75a0034e469e
> 
>> Best regards,
>> --
>> David Hildenbrand (Arm) <david@kernel.org>
> 
> For the series:
> 
> Reviewed-by: Willem de Bruijn <willemb@google.com>
> 
> Thanks, David. Btw, definitely no expectation that all sashiko low
> severity comments get a response, let alone are addressed.
> 
> The series has a merge conflict. Just figuring out how to best
> handle that, but an LGTM in the meantime.

Thanks William! Just let me know if any action from my side is required (rebase
against a specific branch, resend, etc ..).

-- 
Cheers,

David

