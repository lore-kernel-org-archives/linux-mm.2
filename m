Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2E10606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 01:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=asgari.net header.i=@asgari.net header.a=rsa-sha256 header.s=zmail header.b=JcdbxdbZ
Received: by kanga.kvack.org (Postfix)
	id DCAC76B05B2; Wed,  2 Dec 2026 20:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7B8A6B05B3; Wed,  2 Dec 2026 20:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C6A0B6B05B4; Wed,  2 Dec 2026 20:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9CB186B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:08:40 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8FBDAC0586
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:08:39 +0000 (UTC)
X-FDA: 85500886758.02.72019F8
Received: from sender-of-o50.zoho.eu (sender-of-o50.zoho.eu [136.143.169.50])
	by imf17.hostedemail.com (Postfix) with ESMTP id 63D4640007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:08:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=JcdbxdbZ;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net;
	arc=pass ("zohomail.eu:s=zohoarc:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796260117;
	b=JfmPiW/F0CzsdOTtXVECMu0En3SANLTbNbp6HGXvEigmvk+FJ57XONCg+fsFymfb0O0lJM
	HkTb4isaiC59FErobeF2qa8GkXB5O/PIS5VBp0glIad7RfUWHO9bI/+Nc4aK5QKySaTFrK
	p1RHQB0TCx7n3myr+ZmyEr4vapZP1g4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796260117;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MEwSzIkEIpVPg4I9mfscvLcr0NQ1Fkwj39AkpnAhPzE=;
	b=Stdv/mBb56Oa+sqAXHGLKdAoMvT5DHKuTtOI18+kxf+ivQ6v4jY8XIBPqXWshW9AevI3nw
	B8F99XKre3uVCwLgmSI1yEyXCN2c2DaI/vuC3NTO3VsRQ/0LkpzljVM0azIYDG5r8AMdge
	X48CHKZvbUty4l/1WRlDrnx13F9bt0Y=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=asgari.net header.s=zmail header.b=JcdbxdbZ;
	dmarc=none;
	spf=pass (imf17.hostedemail.com: domain of alireza@asgari.net designates 136.143.169.50 as permitted sender) smtp.mailfrom=alireza@asgari.net;
	arc=pass ("zohomail.eu:s=zohoarc:i=1")
ARC-Seal: i=1; a=rsa-sha256; t=1796260101; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=Wk+1DFh4vwZq5pu3k+lg+9KoWJQls1NYn8mH8H75P842H2THLeg3yKlCSZWQAxCNDuHHoodDxB2kUYGjJS1rUL22virX90McSH34aYBcVUcoGVvr+loDpuTgdps4gFXkpjgmqh0ocJ8L0asLcuGpsntPQ2L1eU2b3J3bY4FBrCM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796260101; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MEwSzIkEIpVPg4I9mfscvLcr0NQ1Fkwj39AkpnAhPzE=; 
	b=Y1ABSj53Qhwo+SGT9Xp3/kntbAe3nkO8600lB8Qz+i1B22wTV0Zs3PTL25BQo7XFobcwSB7qe1dx2zJtdT9TAneR2DDkqC8bQMKal2fgAAsAjnI7zCuv5P80xK4Wa6PBi8any2cEMGSE8+k1BXBkod8qxXeHxNdFP7/wceBXDf8=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=asgari.net;
	spf=pass  smtp.mailfrom=alireza@asgari.net;
	dmarc=pass header.from=<alireza@asgari.net>
DKIM-Signature: a=rsa-sha256; b=JcdbxdbZD41WQUrCUTrSLKenrfDUEHkrasV0u6p7uhnOrct8SPkwHNS4vlHihoWwetyP3p7t+2WMAK6sYPC/onAIx1z84Do7TGZDQYYc1fqt+NN2+LznxVgrevrxD85XrhF6tONR+nurjP3yzzOtPQmprvC2QrrxjbJDabuNf/Q=; c=relaxed/relaxed; s=zmail; d=asgari.net; v=1; bh=MEwSzIkEIpVPg4I9mfscvLcr0NQ1Fkwj39AkpnAhPzE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1796260099785260.68242869912706; Thu, 3 Dec 2026 02:08:19 +0100 (CET)
Date: Thu, 03 Dec 2026 02:08:19 +0100
From: Alireza Asgari <alireza@asgari.net>
To: "Florian Westphal" <fw@strlen.de>
Cc: "netfilter-devel" <netfilter-devel@vger.kernel.org>,
	"linux-mm" <linux-mm@kvack.org>,
	"Johannes Weiner" <hannes@cmpxchg.org>,
	"Michal Hocko" <mhocko@kernel.org>,
	"Roman Gushchin" <roman.gushchin@linux.dev>,
	"Shakeel Butt" <shakeel.butt@linux.dev>,
	"Muchun Song" <muchun.song@linux.dev>,
	"Andrew Morton" <akpm@linux-foundation.org>,
	"David Hildenbrand" <david@kernel.org>,
	"Pablo Neira Ayuso" <pablo@netfilter.org>,
	"Phil Sutter" <phil@nwl.cc>, "Shuah Khan" <shuah@kernel.org>,
	"Tejun Heo" <tj@kernel.org>,
	"Vladimir Davydov" <vdavydov.dev@gmail.com>,
	"Chris Down" <chris@chrisdown.name>,
	"Zhang Jiao" <zhangjiao2@cmss.chinamobile.com>,
	"Song Hu" <husong@kylinos.cn>, "cgroups" <cgroups@vger.kernel.org>,
	"netdev" <netdev@vger.kernel.org>,
	"linux-kselftest" <linux-kselftest@vger.kernel.org>
Message-ID: <1a23971f6b0.1bb54762693766.1734365631840356032@asgari.net>
In-Reply-To: <avuHxb9In-dIYj_G@strlen.de>
References: <20261115-b4-nfqueue-memory-accounting-v1-0-b9cc30819997@asgari.net> <20261115-b4-nfqueue-memory-accounting-v1-6-b9cc30819997@asgari.net> <avuHxb9In-dIYj_G@strlen.de>
Subject: Re: [PATCH RFC nf-next 6/9] netfilter: nfqueue: account saved skb
 bytes per queue
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-Rspam-User:
X-Rspamd-Queue-Id: 63D4640007
X-Stat-Signature: ttcmhjguzog1c9sa7t4q3rhtozk5cb7t
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796260116-23623
X-HE-Meta: U2FsdGVkX1+5j4XT14QVq+spEKg0ejSvH9RRSMfd2wngvdST5s1Af6sPuUvTRIS0terEpgQNPKHcnIV/q47rTaUzOgpPiTc5QHGZASeGFYoFQF6IYdDR+yjbAjKXFPsZ5QqyEypBYlFr+dulHGpNfJiRtQsWDrNfezbVX8bA4JlotMhpcz4gQvfgC+f7mVw1VspdTm5zzn8nZ3MgyUZiqJWX6aa8v4zGq6GhrlslGiYBXW0BnhztdaoBJ1h822KXzXh0i/sZEeXjBcwHLds9BEc1rYb5K1vjgycK5K3gDRitOB7Mcrv3LKITOGma4Gb5LgigzbVulL3A5F+ew3Oibs0Bj3ZXMQvLwEyhjmAyKqACGiFUzeYXLZGammisRmU6mdB4YGWeAZhucMPCgT+7BCDFizMPBsLQ3OyelQ8bPw+k/wQsJDclDdvhzv2C4qsWrmqgjfA+OddORXBErW4j/ZwfwJUFzoJBf3VngfMuGb9VVz6WqsDHfyEmyfUZ8BufSvjCjFhDdjT0YCqtilDX7iiA5t2WWfcYnmgOwiXkVyNiv8jXpCrHU932enU6dHKDqAX/DiCaa3tLAA+eCtxpTT+cAVPXRcf3s8NH8a4L/9SDwLYycJlTUrT2SLMJT5mcnViv7+tO4rZVcYjH1RhIzPE1EtsqkFm8hC69iqeNI+MWKtkJT0lceq1dpS1kxr9SjeOPoJRWNpzRRvvshOHOxMthSRdU6UQBoB0Csw/5JS4yEul2HMY20Y0T1DgAaKijQ/Xi/zuqJ0ArJo/6TA+/9aPw8DJi+cEONHY8jJtxpLykasfBEFKG7DxBD8stkMIoLNITJZ/k60bhEVNWoRXgMryPskpzFvAb013PQGywuHs7BiMXc2Bc48eYw4Z1UVSAlKCUA7Pn8y8u6rBiPpDqlttoxsKGgBlZ+EBF3UvFjBbvIwSLPEsOVDaS5qlubLPegmeTB9bAYl+CcneAiyK
 UcotTVZi
 I6Mj90yZvcTZRpjSk3FjEH8QfUJthDaLjXy12fTB6yRi0ehLhdoVwZ/6nD7wy/kwzww2fdtzOmTGLIhUrw41WILfEGzOkQrTlrBqYXuP20cbPMtv1OHSDICrwII6nY60n0+JJiK6qD7c4B6bH3ePYmCWcy27tcDvtPZOlhmTJeOZZmssPcKo3QfMR6EDQ+gObj8sT8H5nfnT6/7HQ+J0YUSNglTu7kO7G5ovVUWG/B6+DCkxVMfUko0AOfZvVpG2kqem8HB9VsrFELs4gDStkkNHYImNfK3tWLiO3XPUVT9ujf9QZqmV2L3yh8OvyXa7tfH0K37ryUHPvvD5T35ksqmE/JoSCIwNsNY6ehvP8vAHrP57D7Yw9PVBmZ64Z8/kUFEsHOQE4zfGGzxzy8ydGaslms7bU2yw2mXXjmO05MH3xRbc3nfrveD4Va9i4BgFDros3PMI7DxMKfzQUBeK5hxsYPPmb/oktac+DJGZMJSbyz0atoG012iUGBAZMAB/fblI4SNmsvVgZTOqziCQkszBRUk++qrIlbkG1ILZKydruPqSdCU29XhiHo8ByVMmyqYfYhdFpQrUSf79Il00ooHaA4tj3uD20sY7fwHST0kCtJoavl140TIrWX61nZ2IEWW+WtKSPYU4we8YOQ5TwEjaxJp96DX2vqt8DMybwwBoBY2Y3IiCtT5h1G8ZEfzLQRYZ4dkTTMCFNGYVmsuBoxBPyBUNn8AyvvpG/htm8ieIwAYImODyhcYBu0cEo9nrTn1MJn8BJ1fxNys1YQGMlpWMDCPnvBTx0si+TyXFmp3nBzAF/fKPyzX9wCTEu6ogzhhobdBF7s5o/kc8G74NBn7ANLTScBO1mVEdRO3fuYgjU/J3l73UkHqikDo5MhY6f6sxdStCnvPg2bI6TOd+D20RSXhYREZLSekB/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

Thanks for the review, and sorry for the slow reply.

> I think u32 is fine for those.

I used u64 because the byte allowance is derived from queue_maxlen, and
the multiplication can exceed 4 GiB. I don't have a use case for more
than that in one queue. I'd keep the packet limit as configured, compute
the byte allowance in u64, and cap it at U32_MAX before storing it.
Would that match what you had in mind?

> I'd suggest DEBUG_NET_WARN_ONCE() here, unless you have a strong
> preference/reason for a full splat here.

Agreed. I'll use DEBUG_NET_WARN_ON_ONCE(inst->mem_used) for the teardown
check.

Thanks,
Alireza




From: Florian Westphal <fw@strlen.de>
To: <alireza@asgari.net>
Cc: <netfilter-devel@vger.kernel.org>, <linux-mm@kvack.org>, "Johannes Weiner"<hannes@cmpxchg.org>, "Michal Hocko"<mhocko@kernel.org>, "Roman Gushchin"<roman.gushchin@linux.dev>, "Shakeel Butt"<shakeel.butt@linux.dev>, "Muchun Song"<muchun.song@linux.dev>, "Andrew Morton"<akpm@linux-foundation.org>, "David Hildenbrand"<david@kernel.org>, "Pablo Neira Ayuso"<pablo@netfilter.org>, "Phil Sutter"<phil@nwl.cc>, "Shuah Khan"<shuah@kernel.org>, "Tejun Heo"<tj@kernel.org>, "Vladimir Davydov"<vdavydov.dev@gmail.com>, "Chris Down"<chris@chrisdown.name>, "Zhang Jiao"<zhangjiao2@cmss.chinamobile.com>, "Song Hu"<husong@kylinos.cn>, <cgroups@vger.kernel.org>, <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Date: Mon, 16 Nov 2026 23:46:29 +0100
Subject: Re: [PATCH RFC nf-next 6/9] netfilter: nfqueue: account saved skb bytes per queue

 > Alireza Asgari via B4 Relay <devnull+alireza.asgari.net@kernel.org> wrote: 
 > > --- a/net/netfilter/nfnetlink_queue.c 
 > > +++ b/net/netfilter/nfnetlink_queue.c 
 > > @@ -92,6 +92,8 @@ struct nfqnl_instance { 
 > >      unsigned int    queue_total; 
 > >      unsigned int    id_sequence;        /* 'sequence' of pkt ids */ 
 > >      struct list_head queue_list;        /* packets in queue */ 
 > > +    u64 mem_limit; 
 > > +    u64 mem_used; 
 >  
 > I think u32 is fine for those.  Or do you see a use case for 2**32 mbyte 
 > worth of queued packets? 
 >  
 > > +/* All release paths use the saved admission cost, including notification undo. */ 
 > > +static void nfqnl_mem_uncharge(struct nfqnl_instance *queue, 
 > > +                   struct nf_queue_entry *entry) 
 > > +{ 
 > > +    lockdep_assert_held(&queue->lock); 
 > > +    queue->mem_used -= entry->truesize; 
 > > +    entry->truesize = 0; 
 > > +} 
 > > + 
 > >  static struct nfqnl_instance * 
 > >  instance_create(struct nfnl_queue_net *q, u_int16_t queue_num, u32 portid) 
 > >  { 
 > > @@ -152,6 +176,7 @@ instance_create(struct nfnl_queue_net *q, u_int16_t queue_num, u32 portid) 
 > >      inst->queue_num = queue_num; 
 > >      inst->peer_portid = portid; 
 > >      inst->queue_maxlen = NFQNL_QMAX_DEFAULT; 
 > > +    inst->mem_limit = nfqnl_mem_limit(NFQNL_QMAX_DEFAULT); 
 > >      inst->copy_range = NFQNL_MAX_COPY_RANGE; 
 > >      inst->copy_mode = NFQNL_COPY_NONE; 
 > >      spin_lock_init(&inst->lock); 
 > > @@ -199,6 +224,7 @@ static void instance_destroy_work(struct work_struct *work) 
 > >      rcu_read_lock(); 
 > >      nfqnl_flush(inst, NULL, 0); 
 > >      rcu_read_unlock(); 
 > > +    WARN_ON_ONCE(inst->mem_used); 
 >  
 > I'd suggest DEBUG_NET_WARN_ONCE() here, unless you have a strong 
 > preference/reason for a full splat here. 
 > 



