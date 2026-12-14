Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFD85606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EdY72hhp
Received: by kanga.kvack.org (Postfix)
	id 721DD6B05B2; Mon, 14 Dec 2026 16:23:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6ABDA6B05B3; Mon, 14 Dec 2026 16:23:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 551566B05B4; Mon, 14 Dec 2026 16:23:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1CC0A6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:23:49 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7459140EAD
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:23:48 +0000 (UTC)
X-FDA: 85543865736.13.D77384D
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf15.hostedemail.com (Postfix) with ESMTP id E31F9A0012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:23:45 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=EdY72hhp;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf15.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797283426;
	b=sQGesmRKK2hBM8gqGex+KlD4+uTZavoZHdLzyY0UPUMbMcSzVvrgNyzyA75nJkk0Ogs11y
	EhaD/EI1gZoyQeRaottR5w3uNESGD8fOnp6eE0KViLvEPtwdeDZpu6KzSKmI+chcKTk2DT
	PbNz+JhHg2ImrAQCqe0COe6trDixVfA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797283426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RsvIZKnKtuHrFKhTaeXcMIjGS6DxdWIZV3HHvsbS5pY=;
	b=rFL3/Xhfc1oKWJTP3IzMWApsEyJcnSH/RiGO+GaA1EwDgtA2veiG/7SwxodaGN8krPxY6h
	QWtOcFFjWW0o3HJn301CxvrxdxJUauWtPwJn5gqWQQy5Rj+B/4rszCvbNfwxsEKwV+YkVU
	VXdLnIMUDXYmtJw8x4gN3qUqNooexc4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=EdY72hhp;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf15.hostedemail.com: domain of mst@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=mst@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797283425;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RsvIZKnKtuHrFKhTaeXcMIjGS6DxdWIZV3HHvsbS5pY=;
	b=EdY72hhpuB66JVrB5isU5GJS5XyL0EKjI8UDTbFC96ePPuDaEUSHdP0BlM/v7m2oGEG9FI
	GiQnHkpzKFMRJWNnpn8/V1GnWAr9CKIgdFQ7AZTm0D/YreWljhVeNX6TANTlBJdYkQDQjx
	qLasefNf5tHSCq2U5iBqisyMGNuYiv8=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-541-jNC7VwJbM_SqxzlTx4LQkA-1; Mon, 14 Dec 2026 21:23:42 +0000
X-MC-Unique: jNC7VwJbM_SqxzlTx4LQkA-1
X-Mimecast-MFC-AGG-ID: jNC7VwJbM_SqxzlTx4LQkA_1797283421
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso21209f8f.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:23:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283421; x=1797888221;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsvIZKnKtuHrFKhTaeXcMIjGS6DxdWIZV3HHvsbS5pY=;
        b=g8gcTgUf54F9O7NPai1A6rnFFnPwp1I/wx7tEovTrDMQlKV+F/sIv/mi8M/6PCBT+u
         XJAKdnLE4ZYSOHzFyxlheybFcgNFbkWV0pkBV7AvxFHj64u4/u7H4Z+hFyY4jumPhhsJ
         Y8dHNpHJIi/0V5/eS0a5oeZtt8WDeLTPXs2IwL0wrpXQmvwY8I/Uk1LqXjtdTpApwP3Q
         SrgFPR8uxRCWYrL6cbIHKUWkiX603ntOLc/bA1b8UOqEq1imKC+buJBanH1M6uFUkhMx
         YIHgHA/tiYDEpu/XJz45mjqC7xoTsk5QYeDoOwgeCOoZFy1QHYIHxvaXfVCZN9eWNpEt
         n/NA==
X-Forwarded-Encrypted: i=1; AL+hErE+Uur+dVfzqj9t54tchu1/pvF602Ua2IEA5OfGt76z0H7MlaREYZDy2IsXRhmNgcxLxzWa8Lu/hw==@kvack.org
X-Gm-Message-State: AB4q+uEdbSBxdZ+8+q/5cBriNbghmlDHzzFrzsv2CuVr+XX5cSoM/mQx
	Zxlyxylwwnow++4a2+3yS8HfCnKT1mNVNVsqY7G3L3M6AYe533ZciiH3tdCUQxmp+5kF7Cggbig
	/Pfmr78r3mS+tO9AM8V05JPaoFvxOwyV+WBfwX6xV4ANhi5MmdZw+
X-Gm-Gg: AZFdTZfufBtWeLXCpGuGaLoUpquVN/drD2TfJ5CfLd5162rW2M4eZWw14X2BCObkzhp
	osDY0XRLLLVt4ueZHcV5GgDJbu4BheR4l3J6OFQEhtKe5uyJMasY2LsZTKCWmHtWpE4P5u4jXfk
	xBT4mxCluq0qDG0o4FSxBYCbk623zxZp8kPnFEKJys8COFW2p5UDkhKA+oAkvszSByiAsZoFctc
	kn6QU/bMNWNeOCSVOpQnzGh5EFmn3Ymg/fe/Jaj7vwZLeqRh4yrv1cvRtgW9Vp6ioqPr7BPlc6i
	5e73MnsmPI7OLFdx8EKNwFhHXfrKq4bB44faVFK5YUVfIbCAIfkfTNAg+Oe6u2nDe1IxGm2WbFv
	faQ/MU5SFBGKXP9VnfwkgIrxUSDLLa95OdK5+uLlc7Q==
X-Received: by 2002:a5d:5f48:0:b0:4e9:1c8b:bcd7 with SMTP id ffacd0b85a97d-4e91dce5eaamr10942f8f.0.1797283420739;
        Mon, 14 Dec 2026 13:23:40 -0800 (PST)
X-Received: by 2002:a5d:5f48:0:b0:4e9:1c8b:bcd7 with SMTP id ffacd0b85a97d-4e91dce5eaamr10875f8f.0.1797283420010;
        Mon, 14 Dec 2026 13:23:40 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90186eba5sm585676f8f.6.2026.12.14.13.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:23:39 -0800 (PST)
Date: Mon, 14 Dec 2026 16:23:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com,
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com,
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk,
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz,
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org,
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org,
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/7] virtio_pmem: add VIRTIO_PMEM_F_DISCARD
Message-ID: <20261214162237-mutt-send-email-mst@kernel.org>
References: <20261214030448.2826328-1-souravpanda@google.com>
 <20261214030448.2826328-5-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261214030448.2826328-5-souravpanda@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: M3ccudtsvZc_YIpY00YfZRuxW9v5M7M2sPGfN1jynNA_1797283421
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ce614q16q1yxacotewamoaee4g6eamir
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E31F9A0012
X-HE-Tag: 1797283425-61533
X-HE-Meta: U2FsdGVkX18BgY5aLlynOGvACxKS6599Cs6LRH0qoRUlht5guOs3jU3Mx4tnVOSN1MEHyU3QdnOMGa46RXeVdOEgr9zUh+RrNXhD6cI0o9l5qtopsp4KSIyLwv/XGP/4FuAZTm5Ml5StjsCVO0oU8SFF4150Bk0k30ePEwPkmfCTcuu49W7afk9icTaPtXNhzSNW8lZs5LyW+cm6vjmOZKZVoo8iTdRulN7qitBnJNjm+krzWgR5OIrOIeKSZjdnYWKjlgKV1P2ej43qshikgOAhqh19l3hXKDCdjYdw/TWqrcl4wbr5cVS4fvvpDQkKiPlDhWU6PQ423+jnn+ODd3IhpxFv3j3BiRCUshS4IvzrTJofB5m0hC/PRxN57T8yydsrNqkeUK/7phYfadaC3N2LZn7y+krGob6M2RJhM24HcPEnJ8kuwCAgiKk357wXLmKeK4RM7W48PSYJEbabGSCw1IrOg0abkU6gpcSxXM1m+An4/2lUUciuI4VNMBBABSpjpNOooBgViYD1GeclUJc3bkhgomDff1R8DneorDKb7g3TlvhV76g0durxzC0Pq9rmjrLgOvi+OwMLBUHsv4gFaiVbW6AYIHXP83s9RjUa0mWrwRXbzUitC9sFqryK77LXRCmWvxuy535A/gRtA/Vqt3foQvdQyhE8ML7G2BlA7RFo6FxdBfkhKX3lCtyy4jlmDNarZLMgVlUuaU/SIPRnQGsXuugOYDG1ZeojHkcIl+wnyxp+SiACNncWIzmaseZl5FsydhiFLfiCFvVOU6QqMIBMoDun11nr58+X8f3EO97AutEUsxiit6dDtzb5I7hmbHmp2fMJI3dAMAOAZ1RFNjnB5xAaAsUkl1T/eX13e41gartoJ+A8QN1AkZrB/lpNf3wei63/Y3MaYHkCsUDQzIHIKntuTuPwtT0LKY4Qzq+tivpgJSlr46JqgOt76HgSwA2Uu0pchkj7OPT
 +vWntqxK
 /rVD3t4J67my41iQWUwu3NPBAiAm6dwAxiVGaPQGyRT0wl9/yilxvv5KkLCubkdbnwe/AfLr/cY0eRZfXCeobcN7e1KS47qbAJ4QGWYePSChCcXxb2hgiHMf6gbR5t60axSQJ+uKNugB2QpMdTvsAoQGdYqJ9jIrOPVjlMjnGwcL0S8eLDelJ+4drvZMlAp5WoJbRg78cSdUT2eYoxGqkdTct2E2/6RXlZOYYniheNla4ZLO3PcGoeFvLrnXaL658IXtavVSm0jnYrNRkOwb8tZs07/8q281pPXQr/jvzeUbxDN8inWcASpCU5F07xbgLMe4LOo35CCb5mPyhE25eE5QYxuEzNQJooCg951TImdbnUJBEGGCzewWA1RlNN5WZ4x8sltKww2OfgTEP9fiUDd34XOqIGdTnWCPoMjELFP3YfSC9jVmtS6ZGv0DJwpZWPWXo4FnPAzso9ntOc5GWK2UkipNhZPZbEk4wb5V6edMyRtCJXfilZ8qMWKpE0tHmdyqWbuf8jkHjr4Em9IN58K7mN4DYje9fUXxcn8BkGqOuTuexloE1u8j9Opmd4vOSoCimJSJnUCC1jR1HA8xHJYUf3iXJ1IrRjcW9UP5iI1sYreYJKdybx3J/wks/A/xs/rsHRnEr0H3+EO5dr2uGW9UJoh13/GKadL9RaFMqwrrzcGjRqmSm22A/jb2d1gjfOMVp7JXNxD0euqKgHrjOQg1/w7TY2wT8lnZw/2tV/m1olXt4MzrsoTmxWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:04:45AM +0000, Sourav Panda wrote:
> A virtio-pmem guest can ask the host to flush the region, but it cannot
> tell the host that part of the region is no longer needed.  The host has
> to preserve every page the guest ever touched for as long as the device
> exists.
> 
> Add a discard request, negotiated with a new feature bit
> VIRTIO_PMEM_F_DISCARD.  The device advertises two config fields:
> discard_granularity, the alignment in bytes that offsets and lengths
> must respect, and max_discard_extents, the number of extents it accepts
> per request.  A request carries a count followed by {offset, len}
> extents relative to the start of the region.  The device validates every
> extent before it releases anything and completes the request once all
> of them are released, after which the guest reads zeroes from those
> ranges.  The status word, so far only zero or non-zero, gets named
> values so the device can tell an invalid request from an I/O error.
> 
> The driver does not trust the advertised values.  A granularity that is
> not a power of two or is smaller than PAGE_SIZE, or an extent count of
> zero, turns the feature off, both when features are validated and when
> the config is read again in probe.  A discard status the driver does not
> know is treated as -EIO.  Flush is unchanged and still turns any non-zero
> status into -EIO.
> 
> Discard requests go through virtio_pmem_submit() like flushes and are
> serialized with them by flush_lock.  A call with more ranges than the
> device accepts is split into several requests, so a failure part way
> through leaves the earlier requests applied.
> 
> The request is installed as the discard operation of the nd_region, so
> device-dax can use it in a later patch without knowing about virtio.
> 
> Signed-off-by: Sourav Panda <souravpanda@google.com>
> ---
>  drivers/nvdimm/nd_virtio.c       | 81 +++++++++++++++++++++++++++++++-
>  drivers/nvdimm/virtio_pmem.c     | 31 ++++++++++++
>  drivers/nvdimm/virtio_pmem.h     |  5 ++
>  include/uapi/linux/virtio_pmem.h | 49 ++++++++++++++++++-

Please note any changes to this file need to be
accompanied by a virtio spec patch and sent to
virtio TC mailing list.

We do not want feature bit conflicts, they are way too painful.


>  4 files changed, 163 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/nvdimm/nd_virtio.c b/drivers/nvdimm/nd_virtio.c
> index b99679611f5c8..1b13d68f2ca0c 100644
> --- a/drivers/nvdimm/nd_virtio.c
> +++ b/drivers/nvdimm/nd_virtio.c
> @@ -38,7 +38,7 @@ static bool virtio_pmem_req_done(struct virtio_pmem_request *req)
>  
>  static void virtio_pmem_complete_err(struct virtio_pmem_request *req)
>  {
> -	req->resp.ret = cpu_to_le32(1);
> +	req->resp.ret = cpu_to_le32(VIRTIO_PMEM_RESP_TYPE_EIO);
>  	virtio_pmem_signal_done(req);
>  }
>  
> @@ -128,7 +128,7 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
>  	while ((req_data = virtqueue_get_buf(vq, &len)) != NULL) {
>  		virtio_pmem_clear_inflight(vpmem, req_data);
>  		virtio_pmem_wake_one_waiter(vpmem);
> -		if (READ_ONCE(vpmem->broken))
> +		if (READ_ONCE(vpmem->broken) || len < sizeof(req_data->resp))
>  			virtio_pmem_complete_err(req_data);
>  		else
>  			virtio_pmem_signal_done(req_data);
> @@ -138,6 +138,22 @@ void virtio_pmem_host_ack(struct virtqueue *vq)
>  }
>  EXPORT_SYMBOL_GPL(virtio_pmem_host_ack);
>  
> +/* Translate a VIRTIO_PMEM_RESP_TYPE_* wire status into an errno. */
> +static int virtio_pmem_resp_to_errno(u32 ret)
> +{
> +	switch (ret) {
> +	case VIRTIO_PMEM_RESP_TYPE_OK:
> +		return 0;
> +	case VIRTIO_PMEM_RESP_TYPE_EINVAL:
> +		return -EINVAL;
> +	case VIRTIO_PMEM_RESP_TYPE_ENOTSUP:
> +		return -EOPNOTSUPP;
> +	case VIRTIO_PMEM_RESP_TYPE_EIO:
> +	default:
> +		return -EIO;
> +	}
> +}
> +
>  /*
>   * Submit one request buffer to the device and wait for the host to complete
>   * it.  Takes ownership of @req_data and drops the caller's kref before
> @@ -282,6 +298,67 @@ static int virtio_pmem_flush(struct nd_region *nd_region)
>  	return status ? -EIO : 0;
>  }
>  
> +struct virtio_pmem_discard_request {
> +	struct virtio_pmem_request base;
> +	struct virtio_pmem_discard_req dreq;
> +};
> +
> +/* virtio_pmem_req_release() frees the allocation through &base */
> +static_assert(offsetof(struct virtio_pmem_discard_request, base) == 0);
> +
> +/**
> + * virtio_pmem_discard - ask the host to release the backing of ranges
> + * @nd_region: region created by virtio_pmem_probe()
> + * @ranges: physical address ranges (inclusive end), validated by
> + *          nvdimm_discard()
> + * @nr: number of ranges
> + *
> + * Sends the ranges in requests of at most vpmem->max_discard_extents
> + * extents.  The host releases all extents of a request, or none if it
> + * rejects one, before completing it; the ranges then read back as zeroes.
> + * A failure leaves the requests sent before it applied.
> + *
> + * Return: 0 on success, -ENOMEM, or the error reported by the host.
> + */
> +int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
> +			unsigned int nr)
> +{
> +	struct virtio_device *vdev = nd_region->provider_data;
> +	struct virtio_pmem *vpmem = vdev->priv;
> +	struct virtio_pmem_discard_request *vreq;
> +	unsigned int i, chunk;
> +	u32 status;
> +	int err;
> +
> +	for (; nr; ranges += chunk, nr -= chunk) {
> +		chunk = min(nr, vpmem->max_discard_extents);
> +		vreq = kzalloc(struct_size(vreq, dreq.extents, chunk),
> +			       GFP_NOIO);
> +		if (!vreq)
> +			return -ENOMEM;
> +
> +		vreq->dreq.type = cpu_to_le32(VIRTIO_PMEM_REQ_TYPE_DISCARD);
> +		vreq->dreq.count = cpu_to_le16(chunk);
> +		for (i = 0; i < chunk; i++) {
> +			vreq->dreq.extents[i].offset =
> +				cpu_to_le64(ranges[i].start - vpmem->start);
> +			vreq->dreq.extents[i].len =
> +				cpu_to_le64(range_len(&ranges[i]));
> +		}
> +
> +		err = virtio_pmem_submit(vpmem, &vreq->base, &vreq->dreq,
> +					 struct_size(&vreq->dreq, extents,
> +						     chunk), &status);
> +		if (err)
> +			return err;
> +		err = virtio_pmem_resp_to_errno(status);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(virtio_pmem_discard);
> +
>  static void virtio_pmem_flush_work(struct work_struct *work)
>  {
>  	struct virtio_pmem_flush_work *flush;
> diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
> index 3e06ff34c4afc..f654c4b0af283 100644
> --- a/drivers/nvdimm/virtio_pmem.c
> +++ b/drivers/nvdimm/virtio_pmem.c
> @@ -45,9 +45,22 @@ static void virtio_pmem_del_vqs(struct virtio_pmem *vpmem)
>  	vpmem->req_vq = NULL;
>  }
>  
> +/* Read the discard parameters; false if the device advertises unusable ones */
> +static bool virtio_pmem_discard_config(struct virtio_device *vdev,
> +				       u64 *granularity, u32 *max_extents)
> +{
> +	virtio_cread_le(vdev, struct virtio_pmem_config, discard_granularity,
> +			granularity);
> +	virtio_cread_le(vdev, struct virtio_pmem_config, max_discard_extents,
> +			max_extents);
> +	return nvdimm_discard_granularity_valid(*granularity) && *max_extents;
> +}
> +
>  static int virtio_pmem_validate(struct virtio_device *vdev)
>  {
>  	struct virtio_shm_region shm_reg;
> +	u64 granularity;
> +	u32 max_extents;
>  
>  	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_SHMEM_REGION) &&
>  		!virtio_get_shm_region(vdev, &shm_reg, (u8)VIRTIO_PMEM_SHMEM_REGION_ID)
> @@ -56,6 +69,13 @@ static int virtio_pmem_validate(struct virtio_device *vdev)
>  				VIRTIO_PMEM_SHMEM_REGION_ID);
>  		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_SHMEM_REGION);
>  	}
> +	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> +	    (!vdev->config->get ||
> +	     !virtio_pmem_discard_config(vdev, &granularity, &max_extents))) {
> +		dev_notice(&vdev->dev,
> +			   "invalid discard config, disabling discard\n");
> +		__virtio_clear_bit(vdev, VIRTIO_PMEM_F_DISCARD);
> +	}
>  	return 0;
>  }
>  
> @@ -66,6 +86,8 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
>  	struct virtio_pmem *vpmem;
>  	struct resource res;
>  	struct virtio_shm_region shm_reg;
> +	u64 granularity;
> +	u32 max_extents;
>  	int err = 0;
>  
>  	if (!vdev->config->get) {
> @@ -133,6 +155,14 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
>  	}
>  
>  	ndr_desc.flush = async_pmem_flush;
> +	/* The config is read again here, so it is checked again */
> +	if (virtio_has_feature(vdev, VIRTIO_PMEM_F_DISCARD) &&
> +	    virtio_pmem_discard_config(vdev, &granularity, &max_extents)) {
> +		vpmem->max_discard_extents =
> +			min_t(u32, max_extents, ND_DISCARD_MAX_RANGES);
> +		ndr_desc.discard = virtio_pmem_discard;
> +		ndr_desc.discard_granularity = granularity;
> +	}
>  	ndr_desc.provider_data = vdev;
>  	set_bit(ND_REGION_PAGEMAP, &ndr_desc.flags);
>  	set_bit(ND_REGION_ASYNC, &ndr_desc.flags);
> @@ -219,6 +249,7 @@ static int virtio_pmem_restore(struct virtio_device *vdev)
>  
>  static unsigned int features[] = {
>  	VIRTIO_PMEM_F_SHMEM_REGION,
> +	VIRTIO_PMEM_F_DISCARD,
>  };
>  
>  static struct virtio_driver virtio_pmem_driver = {
> diff --git a/drivers/nvdimm/virtio_pmem.h b/drivers/nvdimm/virtio_pmem.h
> index 81082a4a215b3..82377a1ffe902 100644
> --- a/drivers/nvdimm/virtio_pmem.h
> +++ b/drivers/nvdimm/virtio_pmem.h
> @@ -68,10 +68,15 @@ struct virtio_pmem {
>  	/* Memory region information */
>  	__u64 start;
>  	__u64 size;
> +
> +	/* Extents per discard request, set if VIRTIO_PMEM_F_DISCARD is used */
> +	u32 max_discard_extents;
>  };
>  
>  void virtio_pmem_host_ack(struct virtqueue *vq);
>  void virtio_pmem_mark_broken(struct virtio_pmem *vpmem);
>  void virtio_pmem_drain(struct virtio_pmem *vpmem);
>  int async_pmem_flush(struct nd_region *nd_region, struct bio *bio);
> +int virtio_pmem_discard(struct nd_region *nd_region, const struct range *ranges,
> +			unsigned int nr);
>  #endif
> diff --git a/include/uapi/linux/virtio_pmem.h b/include/uapi/linux/virtio_pmem.h
> index ede4f3564977d..2698f7a7410a2 100644
> --- a/include/uapi/linux/virtio_pmem.h
> +++ b/include/uapi/linux/virtio_pmem.h
> @@ -17,6 +17,11 @@
>  /* Feature bits */
>  /* guest physical address range will be indicated as shared memory region 0 */
>  #define VIRTIO_PMEM_F_SHMEM_REGION 0
> +/*
> + * Device supports VIRTIO_PMEM_REQ_TYPE_DISCARD: the guest can ask the host
> + * to release the backing store of ranges of the pmem region.
> + */
> +#define VIRTIO_PMEM_F_DISCARD 1
>  
>  /* shmid of the shared memory region corresponding to the pmem */
>  #define VIRTIO_PMEM_SHMEM_REGION_ID 0
> @@ -24,12 +29,29 @@
>  struct virtio_pmem_config {
>  	__le64 start;
>  	__le64 size;
> +	/*
> +	 * Valid when VIRTIO_PMEM_F_DISCARD is negotiated:
> +	 * @discard_granularity: power-of-2 byte alignment (>= PAGE_SIZE) for
> +	 *   discard extent offsets and lengths.
> +	 * @max_discard_extents: maximum number of extents per discard request,
> +	 *   1..65535 (virtio_pmem_discard_req.count is 16 bits wide).
> +	 */
> +	__le64 discard_granularity;
> +	__le32 max_discard_extents;
> +	__le32 reserved;
>  };
>  
>  #define VIRTIO_PMEM_REQ_TYPE_FLUSH      0
> +#define VIRTIO_PMEM_REQ_TYPE_DISCARD    1
> +
> +/* Host return status (struct virtio_pmem_resp.ret) */
> +#define VIRTIO_PMEM_RESP_TYPE_OK	0
> +#define VIRTIO_PMEM_RESP_TYPE_EIO	1
> +#define VIRTIO_PMEM_RESP_TYPE_EINVAL	2
> +#define VIRTIO_PMEM_RESP_TYPE_ENOTSUP	3
>  
>  struct virtio_pmem_resp {
> -	/* Host return status corresponding to flush request */
> +	/* Host return status corresponding to the request */
>  	__le32 ret;
>  };
>  
> @@ -38,4 +60,29 @@ struct virtio_pmem_req {
>  	__le32 type;
>  };
>  
> +struct virtio_pmem_discard_extent {
> +	/* byte offset relative to the start of the pmem region */
> +	__le64 offset;
> +	/* number of bytes, non-zero */
> +	__le64 len;
> +};
> +
> +/*
> + * VIRTIO_PMEM_REQ_TYPE_DISCARD request.  Offsets and lengths must be
> + * multiples of virtio_pmem_config.discard_granularity, and @count must be
> + * in 1..virtio_pmem_config.max_discard_extents.  The device validates every
> + * extent before releasing any backing store (e.g. fallocate(FALLOC_FL_PUNCH_HOLE)
> + * on the host file) and only completes the request once all extents have
> + * been released; subsequent guest reads of the ranges return zeroes.
> + */
> +struct virtio_pmem_discard_req {
> +	/* VIRTIO_PMEM_REQ_TYPE_DISCARD */
> +	__le32 type;
> +	/* reserved, must be zero */
> +	__le16 flags;
> +	/* number of valid entries in @extents */
> +	__le16 count;
> +	struct virtio_pmem_discard_extent extents[];
> +};
> +
>  #endif
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 

